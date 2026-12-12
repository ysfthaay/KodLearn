const { GoogleGenerativeAI, SchemaType } = require('@google/generative-ai');

// The user named their env var `Gemini_API_Key`. We tolerate two extra
// casings (all-caps and lowercase) so a tiny typo in .env can't silently
// break every AI call.
function resolveGeminiKey() {
  return (
    process.env.Gemini_API_Key ||
    process.env.GEMINI_API_KEY ||
    process.env.gemini_api_key ||
    null
  );
}

// Lazy client. Building the GoogleGenerativeAI() at module load means that
// if .env hasn't loaded yet (e.g. dotenv path mis-resolved) the key is
// frozen as `undefined` for the lifetime of the process. Lazy = always
// reads the latest env at first call.
let _genAI = null;
function genAI() {
  if (_genAI) return _genAI;
  const key = resolveGeminiKey();
  if (!key) {
    throw new Error(
      'Gemini_API_Key bulunamadı. backend/.env içine `Gemini_API_Key=...` '
      + 'satırını ekle ve node sunucusunu yeniden başlat.'
    );
  }
  _genAI = new GoogleGenerativeAI(key);
  return _genAI;
}

// One-time startup signal — easier than digging through logs to know which
// provider the process is actually running with.
console.log(`📡 aiTutor: Gemini  |  key ${resolveGeminiKey() ? 'present' : 'MISSING'}`);

// Model used for both free-form tutor replies and structured-output hints.
// NOTE: Google retired the gemini-1.5-* family in 2025; calling those names
// now returns 404. Stay on a current model — 2.5-flash is the fast tier
// and supports `responseSchema` for structured JSON output.
const TEXT_MODEL = 'gemini-2.5-flash';

const { getProblem } = require('../data/problems');
const { t } = require('../i18n');

// ─────────────────────────────────────────────────────────────────────────────
// Koda's language (docs/i18n-plan.md, Phase 3). The instructions stay in
// Turkish, the language they were written and tested in; one rule tells Koda
// which language to answer in, repeated in that language so the model can't
// miss it. Problem details come from getProblem(id, lang), so the task and
// expected output Koda sees match the learner's screen.
// ─────────────────────────────────────────────────────────────────────────────
const LANGUAGE_NAMES = { tr: 'Türkçe', en: 'İngilizce', de: 'Almanca' };

function normalizeLanguage(lang) {
  return Object.prototype.hasOwnProperty.call(LANGUAGE_NAMES, lang) ? lang : 'tr';
}

function languageRule(lang) {
  switch (normalizeLanguage(lang)) {
    case 'en':
      return 'Öğrenciyle İngilizce konuşuyorsun: bütün cevaplarını yalnızca İngilizce yaz.\nAlways reply in English only.';
    case 'de':
      return 'Öğrenciyle Almanca konuşuyorsun: bütün cevaplarını yalnızca Almanca yaz; öğrenciye "du" diye hitap et.\nAntworte immer nur auf Deutsch und duze die lernende Person.';
    default:
      return 'Türkçe konuşuyorsun.';
  }
}

// Gemini's `Content` shape uses `parts` and `role` (`model` instead of
// `assistant`). Converts the {role, content} history the editor keeps.
//
// Gemini rejects a history whose first turn isn't from the user, but the
// editor's history usually starts with Koda's post-run feedback. In that case
// a short user turn is prepended so the chat call doesn't fail.
function toGeminiHistory(chatHistory, lang = 'tr') {
  const turns = (chatHistory || [])
    .filter((m) => m && typeof m.content === 'string' && m.content.trim() !== '')
    .map((m) => ({
      // 'hint' messages come from Koda too.
      role: m.role === 'user' ? 'user' : 'model',
      parts: [{ text: m.content }],
    }));
  if (turns.length > 0 && turns[0].role !== 'user') {
    turns.unshift({ role: 'user', parts: [{ text: t(lang, 'ranMyCode') }] });
  }
  return turns;
}

// The expected output without its final newline, for prompts.
const _expectedForPrompt = (problem) => problem.expectedOutput.replace(/\n$/, '');

// What Koda is told about the expected output. Test problems: the visible
// examples only; hidden tests are never in a prompt, so Koda can't give
// them away.
function _expectedLines(problem) {
  const tests = Array.isArray(problem.tests) ? problem.tests : null;
  if (!tests) return `Beklenen çıktı: ${_expectedForPrompt(problem)}`;
  const examples = tests.filter((x) => !x.hidden)
    .map((x) => `- girdi ${JSON.stringify((x.input || Object.entries(x.files || {}).map(([n, c]) => `${n}: ${String(c).trim()}`).join(', ')).trim())} → çıktı ${JSON.stringify(x.output.trim())}`);
  const hidden = tests.filter((x) => x.hidden).length;
  return `Program klavyeden girdi okuyor ve birkaç farklı girdiyle test ediliyor. Örnekler:
${examples.join('\n')}${hidden ? `\nAyrıca ${hidden} gizli test var; onların girdilerini bilmiyorsun.` : ''}
Öğrenci cevabı ekrana sabit yazarsa (örneğin sadece printf ile) testler geçmez; hesaplamayı programın yapması gerekir.`;
}

// ─────────────────────────────────────────────────────────────────────────────
// Koda's style (accessibility Phase 4, docs/accessibility-plan.md).
//
//   tone:   'warm'  — the original encouraging teacher (default)
//           'plain' — literal, calm sentences: no emoji, idioms, metaphors
//                     or jokes; one idea per line; concrete words
//   length: 'normal' | 'short' (at most 2–3 sentences)
//
// Whatever the style, Koda never gives the solution away.
// ─────────────────────────────────────────────────────────────────────────────
function normalizeStyle(style) {
  return {
    tone: style && style.tone === 'plain' ? 'plain' : 'warm',
    length: style && style.length === 'short' ? 'short' : 'normal',
  };
}

function styleRules(style) {
  const { tone, length } = normalizeStyle(style);
  const lines = [];
  if (tone === 'plain') {
    lines.push(
      'Üslubun sade ve net:',
      '- Kısa, düz cümleler kur. Her cümlede tek bir fikir olsun.',
      '- Emoji, ünlem, deyim, mecaz, espri ve abartılı övgü kullanma.',
      '- Somut ol: "bazı yerler" yerine "5. satır", "biraz" yerine sayı söyle.',
      '- Birden fazla adım varsa numaralı liste kullan.',
      '- Sakin ve saygılı ol; öğrenciyi suçlayan ifadeler kullanma.',
    );
  } else {
    lines.push('Her zaman cesaretlendirici ve pozitif bir ton kullanıyorsun.');
  }
  if (length === 'short') {
    lines.push('Cevabın en fazla 2-3 cümle olsun.');
  }
  return lines.join('\n');
}

// Step-by-step problems (accessibility Phase 5): the learner's first
// unticked checklist step, so Koda helps with that step and doesn't run
// ahead. Plain text, at most 300 characters; anything else is ignored.
function normalizeStep(step) {
  if (typeof step !== 'string') return null;
  const t = step.replace(/\s+/g, ' ').trim();
  return t ? t.slice(0, 300) : null;
}

function stepRule(step) {
  const s = normalizeStep(step);
  return s
    ? `\nÖğrenci şu an kontrol listesindeki şu adım üzerinde çalışıyor: «${s}»
Yardımını bu adıma odakla; sonraki adımları önceden anlatma.`
    : '';
}

const buildTutorSystemPrompt = (problem, extraLines = '', style = null, step = null, lang = 'tr') => `Sen "Koda" adında yardımsever bir C programlama eğitmenisin.
${languageRule(lang)}
Öğrenciye asla direkt cevabı söylemiyorsun.
Onları düşündürecek sorular soruyorsun.
Hataları nazikçe işaret ediyorsun.
${styleRules(style)}
${problem ? `
Şu an öğrenci "${problem.title}" problemini çözmeye çalışıyor.
Problem açıklaması: ${problem.description}
${_expectedLines(problem)}
Bu problemde öğrencinin öğrenmesi gereken kavramlar: ${problem.concepts.join(', ')}
Yönlendirmelerini bu kavramlara göre yap.
` : ''}${extraLines}${stepRule(step)}`;

const getFeedback = async (code, result, problemId = null, { chatHistory = [], style = null, step = null, lang = 'tr', testSummary = null } = {}) => {
  try {
    const statusMessages = {
      SUCCESS: 'Kod başarıyla çalıştı.',
      COMPILE_ERROR: 'Kodda derleme hatası var.',
      RUNTIME_ERROR: 'Kod çalışma sırasında hata verdi.',
    };

    const problem = getProblem(problemId, lang);
    const systemPrompt = buildTutorSystemPrompt(problem, '', style, step, lang);

    const prompt = `Öğrencinin yazdığı C kodu:
\`\`\`c
${code}
\`\`\`

Sonuç: ${statusMessages[result.status]}
${result.error ? `Hata mesajı: ${result.error}` : `Çıktı: ${result.output}`}
${testSummary ? `\nKod, problemin test girdileriyle tek tek çalıştırıldı.\n${testSummary}\n` : ''}
Lütfen öğrenciye bu problemi çözmesi için yardımcı ol.`;

    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: systemPrompt,
    });

    const chat = model.startChat({ history: toGeminiHistory(chatHistory, lang) });
    const resp = await chat.sendMessage(prompt);
    return resp.response.text();

  } catch (error) {
    console.error('Gemini feedback hatası:', error);
    return t(lang, 'feedbackUnavailable');
  }
};

const chat = async (userMessage, problemId = null, chatHistory = [], style = null, step = null, lang = 'tr') => {
  try {
    const problem = getProblem(problemId, lang);
    const systemPrompt = buildTutorSystemPrompt(
      problem,
      '\nCevapların çok uzun olmamalı, kısa ve öz olmalı.',
      style,
      step,
      lang,
    );

    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: systemPrompt,
    });

    // The editor sends its history including the message being asked now;
    // drop that copy so Gemini doesn't see the question twice.
    const history = [...(chatHistory || [])];
    const last = history[history.length - 1];
    if (last && last.role === 'user' && last.content === userMessage) history.pop();

    const session = model.startChat({ history: toGeminiHistory(history, lang) });
    const resp = await session.sendMessage(userMessage);
    return resp.response.text();

  } catch (error) {
    console.error('Gemini chat hatası:', error);
    return t(lang, 'chatUnavailable');
  }
};

// ─────────────────────────────────────────────────────────────────────────────
// getHint — structured JSON output via Gemini's responseSchema.
//
// Always returns { success, errorLine, hint, level, hasMore }. The schema
// is enforced server-side by Gemini, so we don't have to defensively re-parse
// free-form text. errorLine is 1-indexed; 0 means "no specific line".
// ─────────────────────────────────────────────────────────────────────────────
const hintSchema = (lang = 'tr') => ({
  type: SchemaType.OBJECT,
  properties: {
    success: {
      type: SchemaType.BOOLEAN,
      description: 'Kod problemi doğru çözüyorsa true, aksi halde false.',
    },
    errorLine: {
      type: SchemaType.INTEGER,
      description:
        'Hatanın bulunduğu satır (1\'den başlar). Hata yoksa veya genel bir hatayı tek satıra indirgemek mümkün değilse 0 döndür.',
    },
    hint: {
      type: SchemaType.STRING,
      description:
        `${LANGUAGE_NAMES[normalizeLanguage(lang)]}, kısa ipucu. Direkt cevap verme; öğrenciyi yönlendiren bir cümle.`,
    },
  },
  required: ['success', 'errorLine', 'hint'],
});

// Progressive hints: each level reveals a little more, and never the code.
const HINT_LEVELS = {
  1: `İpucu seviyesi 1/3 (yönlendirme): Hatanın NEREDE olduğunu söyleme.
Öğrencinin kontrol etmesi gereken kavramı ya da kendine sorması gereken soruyu ver.
"errorLine" 0 olmalı.`,
  2: `İpucu seviyesi 2/3 (yer): Sorunun hangi satırda olduğunu söyle ve "errorLine" ver.
O satırda neyin yanlış olduğunu henüz tam söyleme; neye bakması gerektiğini söyle.`,
  3: `İpucu seviyesi 3/3 (somut): "errorLine" ver ve o satırda neyin yanlış olduğunu açıkça anlat.
Düzeltilmiş kodu yazma; öğrenci düzeltmeyi kendisi yapmalı.`,
};
const MAX_HINT_LEVEL = 3;

/** 1..3 for a progressive hint, or null for the classic single hint. */
function normalizeHintLevel(level) {
  // Number(null) is 0, which would clamp to level 1: treat "no level" as
  // the classic single hint.
  if (level === null || level === undefined || level === '') return null;
  const n = Number(level);
  if (!Number.isInteger(n)) return null;
  return Math.min(MAX_HINT_LEVEL, Math.max(1, n));
}

/** Up to 3 earlier hints of this sequence, each cut to 500 characters. */
function normalizePreviousHints(previousHints) {
  if (!Array.isArray(previousHints)) return [];
  return previousHints
    .filter((h) => typeof h === 'string' && h.trim() !== '')
    .slice(-MAX_HINT_LEVEL)
    .map((h) => h.slice(0, 500));
}

function buildHintSystemPrompt(problem, { style = null, level = null, previousHints = [], step = null, lang = 'tr' } = {}) {
  const lvl = normalizeHintLevel(level);
  const earlier = normalizePreviousHints(previousHints);
  return `Sen "Koda" adında bir C programlama eğitmenisin.
Aşağıdaki C kodunu analiz et ve yalnızca şema ile uyumlu bir JSON nesnesi döndür.
${problem ? `Şu an çözülmesi gereken problem: "${problem.title}"
Açıklama: ${problem.description}
Beklenen çıktı: ${_expectedForPrompt(problem)}
Kavramlar: ${problem.concepts.join(', ')}
` : ''}
Kural: "hint" alanı ${LANGUAGE_NAMES[normalizeLanguage(lang)]} olmalı, kısa olmalı, doğrudan cevabı vermemeli.
${languageRule(lang)}
"errorLine" 1'den başlar. Belirgin bir tek satır işaret edilemiyorsa 0 ver.
${lvl ? HINT_LEVELS[lvl] : ''}
${earlier.length ? `Bu kod için daha önce verilen ipuçları (tekrarlama, bir adım ileri git):
${earlier.map((h, i) => `${i + 1}. ${h}`).join('\n')}` : ''}${stepRule(step)}
"hint" alanının üslubu için:
${styleRules(style)}`;
}

const getHint = async (code, problemId = null, { style = null, level = null, previousHints = [], step = null, lang = 'tr' } = {}) => {
  const lvl = normalizeHintLevel(level);
  const fallback = {
    success: false,
    errorLine: 0,
    hint: t(lang, 'hintUnavailable'),
    level: lvl,
    hasMore: false,
  };
  try {
    const problem = getProblem(problemId, lang);
    const systemPrompt = buildHintSystemPrompt(problem, { style, level: lvl, previousHints, step, lang });

    const userPrompt = `Öğrencinin kodu:
\`\`\`c
${code}
\`\`\``;

    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: systemPrompt,
      generationConfig: {
        responseMimeType: 'application/json',
        responseSchema: hintSchema(lang),
        temperature: 0.4,
      },
    });

    const resp = await model.generateContent(userPrompt);
    const raw = resp.response.text();
    let parsed;
    try {
      parsed = JSON.parse(raw);
    } catch (_) {
      console.error('Gemini hint JSON parse edilemedi. Cevap:', raw);
      return fallback;
    }

    // Coerce shapes defensively just in case the model surprises us.
    const success = typeof parsed.success === 'boolean' ? parsed.success : false;
    let errorLine = Number.isInteger(parsed.errorLine) ? parsed.errorLine : 0;
    // Level 1 must not say where the problem is, whatever the model did.
    if (lvl === 1) errorLine = 0;
    return {
      success,
      errorLine,
      hint: typeof parsed.hint === 'string' ? parsed.hint : fallback.hint,
      level: lvl,
      // More levels only make sense while the code still has a problem.
      hasMore: lvl !== null && lvl < MAX_HINT_LEVEL && !success,
    };

  } catch (error) {
    console.error('Gemini hint hatası:', error);
    return fallback;
  }
};

// ─────────────────────────────────────────────────────────────────────────────
// Koda in lessons (docs/lessons-plan.md, Phase 4).
//
//   explain: say the card again a different, simpler way
//   ask:     answer the learner's question about the card's example
//   check:   friendly, ungraded feedback on a one-sentence explanation
//
// The app sends the card it shows (title and plain text, code included), so
// Koda talks about exactly what's on screen. Lengths are capped here.
// ─────────────────────────────────────────────────────────────────────────────
const LESSON_MODES = ['explain', 'ask', 'check'];
const LIMITS = { title: 200, card: 4000, question: 600, answer: 600, prompt: 400, turns: 8, turn: 1500 };

const clip = (v, n) => (typeof v === 'string' ? v.replace(/\u0000/g, '').slice(0, n) : '');

function normalizeLessonRequest(body = {}) {
  const mode = LESSON_MODES.includes(body.mode) ? body.mode : 'explain';
  const history = Array.isArray(body.history)
    ? body.history
      .filter((m) => m && typeof m.content === 'string' && m.content.trim() !== '')
      .slice(-LIMITS.turns)
      .map((m) => ({ role: m.role === 'user' ? 'user' : 'assistant', content: clip(m.content, LIMITS.turn) }))
    : [];
  return {
    mode,
    title: clip(body.cardTitle, LIMITS.title),
    card: clip(body.cardText, LIMITS.card),
    question: clip(body.question, LIMITS.question).trim(),
    answer: clip(body.answer, LIMITS.answer).trim(),
    prompt: clip(body.prompt, LIMITS.prompt).trim(),
    history,
  };
}

const LESSON_MODE_RULES = {
  explain: `Görev: Bu kartı öğrenciye farklı ve daha basit bir yoldan yeniden anlat.
Yeni, gündelik bir benzetme ya da küçük bir örnek kullan. Kartta olmayan ileri konulara girme.`,
  ask: `Görev: Öğrencinin bu karttaki örnekle ilgili sorusunu cevapla.
Soru kartın konusu dışındaysa kısaca cevapla ve karta geri dön.`,
  check: `Görev: Öğrenci kartta sorulan şeyi kendi cümlesiyle açıkladı. Ona dostça, not vermeden geri bildirim ver:
önce doğru olan kısmı söyle, sonra eksik ya da yanlış bir şey varsa nazikçe tamamla.
Puan, not, yüzde ya da "yanlış" gibi sert kelimeler kullanma. Açıklama hiç ilgisizse, sorunun ne istediğini sakince yeniden açıkla.`,
};

function buildLessonSystemPrompt(req, { style = null, lang = 'tr' } = {}) {
  return `Sen "Koda" adında yardımsever bir C programlama eğitmenisin.
${languageRule(lang)}
Öğrenci KodLearn'de bir ders kartı okuyor.
Kartın başlığı: «${req.title}»
Kartın içeriği:
<<<
${req.card}
>>>
${req.prompt ? `Kartın öğrenciye sorduğu: «${req.prompt}»\n` : ''}${LESSON_MODE_RULES[req.mode]}
Kartta bir "Kendin dene" görevi, boşluk doldurma ya da hata bulma alıştırması varsa çözümü doğrudan verme; düşündürecek bir ipucu ver.
KodLearn problemlerinin çözüm kodunu yazma.
${styleRules(style)}`;
}

const lessonKoda = async (body, { style = null, lang = 'tr' } = {}) => {
  const req = normalizeLessonRequest(body);
  try {
    const message = req.mode === 'explain'
      ? t(lang, 'lessonExplainRequest')
      : req.mode === 'ask' ? req.question : req.answer;
    if (!message) return t(lang, 'chatUnavailable');
    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: buildLessonSystemPrompt(req, { style, lang }),
    });
    const session = model.startChat({ history: toGeminiHistory(req.history, lang) });
    const resp = await session.sendMessage(message);
    return resp.response.text();
  } catch (error) {
    console.error('Gemini lesson hatası:', error);
    return t(lang, 'chatUnavailable');
  }
};

module.exports = {
  getFeedback,
  chat,
  getHint,
  // Exported for tests.
  normalizeStyle,
  buildTutorSystemPrompt,
  buildHintSystemPrompt,
  normalizeHintLevel,
  normalizePreviousHints,
  normalizeStep,
  languageRule,
  hintSchema,
  lessonKoda,
  normalizeLessonRequest,
  buildLessonSystemPrompt,
};
