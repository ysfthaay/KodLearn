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

// Gemini's `Content` shape uses `parts` and `role` (`model` instead of
// `assistant`). Converts the {role, content} history the editor keeps.
//
// Gemini rejects a history whose first turn isn't from the user, but the
// editor's history usually starts with Koda's post-run feedback. In that case
// a short user turn is prepended so the chat call doesn't fail.
function toGeminiHistory(chatHistory) {
  const turns = (chatHistory || [])
    .filter((m) => m && typeof m.content === 'string' && m.content.trim() !== '')
    .map((m) => ({
      // 'hint' messages come from Koda too.
      role: m.role === 'user' ? 'user' : 'model',
      parts: [{ text: m.content }],
    }));
  if (turns.length > 0 && turns[0].role !== 'user') {
    turns.unshift({ role: 'user', parts: [{ text: 'Kodumu çalıştırdım.' }] });
  }
  return turns;
}

// The expected output without its final newline, for prompts.
const _expectedForPrompt = (problem) => problem.expectedOutput.replace(/\n$/, '');

const buildTutorSystemPrompt = (problem, extraLines = '') => `Sen "Koda" adında yardımsever bir C programlama eğitmenisin.
Türkçe konuşuyorsun.
Öğrenciye asla direkt cevabı söylemiyorsun.
Onları düşündürecek sorular soruyorsun.
Hataları nazikçe işaret ediyorsun.
Her zaman cesaretlendirici ve pozitif bir ton kullanıyorsun.
${problem ? `
Şu an öğrenci "${problem.title}" problemini çözmeye çalışıyor.
Problem açıklaması: ${problem.description}
Beklenen çıktı: ${_expectedForPrompt(problem)}
Bu problemde öğrencinin öğrenmesi gereken kavramlar: ${problem.concepts.join(', ')}
Yönlendirmelerini bu kavramlara göre yap.
` : ''}${extraLines}`;

const getFeedback = async (code, result, problemId = null, chatHistory = []) => {
  try {
    const statusMessages = {
      SUCCESS: 'Kod başarıyla çalıştı.',
      COMPILE_ERROR: 'Kodda derleme hatası var.',
      RUNTIME_ERROR: 'Kod çalışma sırasında hata verdi.',
    };

    const problem = getProblem(problemId);
    const systemPrompt = buildTutorSystemPrompt(problem);

    const prompt = `Öğrencinin yazdığı C kodu:
\`\`\`c
${code}
\`\`\`

Sonuç: ${statusMessages[result.status]}
${result.error ? `Hata mesajı: ${result.error}` : `Çıktı: ${result.output}`}

Lütfen öğrenciye bu problemi çözmesi için yardımcı ol.`;

    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: systemPrompt,
    });

    const chat = model.startChat({ history: toGeminiHistory(chatHistory) });
    const resp = await chat.sendMessage(prompt);
    return resp.response.text();

  } catch (error) {
    console.error('Gemini feedback hatası:', error);
    return 'Şu an geri bildirim verilemiyor, lütfen tekrar dene.';
  }
};

const chat = async (userMessage, problemId = null, chatHistory = []) => {
  try {
    const problem = getProblem(problemId);
    const systemPrompt = buildTutorSystemPrompt(
      problem,
      '\nCevapların çok uzun olmamalı, kısa ve öz olmalı.',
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

    const session = model.startChat({ history: toGeminiHistory(history) });
    const resp = await session.sendMessage(userMessage);
    return resp.response.text();

  } catch (error) {
    console.error('Gemini chat hatası:', error);
    return 'Şu an cevap verilemiyor, lütfen tekrar dene.';
  }
};

// ─────────────────────────────────────────────────────────────────────────────
// getHint — structured JSON output via Gemini's responseSchema.
//
// Always returns an object of shape { success, errorLine, hint }. The schema
// is enforced server-side by Gemini, so we don't have to defensively re-parse
// free-form text. errorLine is 1-indexed; 0 means "no specific line".
// ─────────────────────────────────────────────────────────────────────────────
const HINT_SCHEMA = {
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
        'Türkçe, kısa ipucu. Direkt cevap verme; öğrenciyi yönlendiren bir cümle.',
    },
  },
  required: ['success', 'errorLine', 'hint'],
};

const getHint = async (code, problemId = null) => {
  const fallback = {
    success: false,
    errorLine: 0,
    hint: 'Şu an ipucu üretilemiyor, lütfen birazdan tekrar dene.',
  };
  try {
    const problem = getProblem(problemId);

    const systemPrompt = `Sen "Koda" adında bir C programlama eğitmenisin.
Aşağıdaki C kodunu analiz et ve yalnızca şema ile uyumlu bir JSON nesnesi döndür.
${problem ? `Şu an çözülmesi gereken problem: "${problem.title}"
Açıklama: ${problem.description}
Beklenen çıktı: ${_expectedForPrompt(problem)}
Kavramlar: ${problem.concepts.join(', ')}
` : ''}
Kural: "hint" alanı Türkçe olmalı, kısa olmalı, doğrudan cevabı vermemeli.
"errorLine" 1'den başlar. Belirgin bir tek satır işaret edilemiyorsa 0 ver.`;

    const userPrompt = `Öğrencinin kodu:
\`\`\`c
${code}
\`\`\``;

    const model = genAI().getGenerativeModel({
      model: TEXT_MODEL,
      systemInstruction: systemPrompt,
      generationConfig: {
        responseMimeType: 'application/json',
        responseSchema: HINT_SCHEMA,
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
    return {
      success: typeof parsed.success === 'boolean' ? parsed.success : false,
      errorLine: Number.isInteger(parsed.errorLine) ? parsed.errorLine : 0,
      hint: typeof parsed.hint === 'string' ? parsed.hint : fallback.hint,
    };

  } catch (error) {
    console.error('Gemini hint hatası:', error);
    return fallback;
  }
};

module.exports = { getFeedback, chat, getHint };
