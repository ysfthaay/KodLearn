// The learner's language on the server (docs/i18n-plan.md, Phase 3).
//
// The app sends its language in `Accept-Language` (REST) or as `lang`
// (WebSocket runs). Turkish is the fallback, as in the app.

const LANGUAGES = ['tr', 'en', 'de'];
const DEFAULT_LANGUAGE = 'tr';

/** 'en-GB,en;q=0.9,de' → 'en'. Unknown or missing → 'tr'. */
function pickLanguage(value) {
  if (typeof value !== 'string') return DEFAULT_LANGUAGE;
  for (const part of value.split(',')) {
    const code = part.split(';')[0].trim().slice(0, 2).toLowerCase();
    if (LANGUAGES.includes(code)) return code;
  }
  return DEFAULT_LANGUAGE;
}

/** Express middleware: puts the request's language on `req.lang`. */
function language(req, _res, next) {
  req.lang = pickLanguage(req.get('Accept-Language'));
  next();
}

const MESSAGES = {
  apiRunning: { tr: 'KodLearn API çalışıyor 🚀', en: 'KodLearn API is running 🚀', de: 'KodLearn-API läuft 🚀' },
  codeEmpty: { tr: 'Kod boş olamaz.', en: "The code can't be empty.", de: 'Der Code darf nicht leer sein.' },
  messageEmpty: { tr: 'Mesaj boş olamaz.', en: "The message can't be empty.", de: 'Die Nachricht darf nicht leer sein.' },
  serverError: { tr: 'Sunucu hatası.', en: 'Server error.', de: 'Serverfehler.' },
  problemNotFound: { tr: 'Problem bulunamadı.', en: 'Problem not found.', de: 'Aufgabe nicht gefunden.' },
  lessonNotFound: { tr: 'Ders bulunamadı.', en: 'Lesson not found.', de: 'Lektion nicht gefunden.' },
  forbidden: { tr: 'Yetkisiz.', en: 'Not allowed.', de: 'Nicht erlaubt.' },
  sessionRequired: { tr: 'Oturum gerekli.', en: 'You need to sign in.', de: 'Du musst angemeldet sein.' },
  emailNotVerified: { tr: 'E-posta doğrulanmamış.', en: 'Email not verified.', de: 'E-Mail nicht bestätigt.' },
  sessionInvalid: { tr: 'Geçersiz veya süresi dolmuş oturum.', en: 'Invalid or expired session.', de: 'Ungültige oder abgelaufene Sitzung.' },
  wsSessionInvalid: {
    tr: 'Oturum doğrulanamadı. Sayfayı yenileyip tekrar giriş yap.',
    en: "Your session couldn't be verified. Reload the page and sign in again.",
    de: 'Deine Sitzung konnte nicht bestätigt werden. Lade die Seite neu und melde dich wieder an.',
  },
  invalidMessage: { tr: 'Geçersiz mesaj.', en: 'Invalid message.', de: 'Ungültige Nachricht.' },
  timeout: { tr: 'Zaman aşımı (10s)', en: 'Time limit reached (10s)', de: 'Zeitlimit erreicht (10 s)' },
  timeoutInput: {
    tr: 'Zaman aşımı: program 60 saniye içinde bitmedi ya da girdi gelmedi.',
    en: 'Time limit reached: the program did not finish, or got no input, within 60 seconds.',
    de: 'Zeitlimit erreicht: Das Programm war nach 60 Sekunden nicht fertig oder hat keine Eingabe bekommen.',
  },
  outputTooLong: { tr: 'Çıktı çok uzun (1 MB sınırı)', en: 'Output too long (1 MB limit)', de: 'Ausgabe zu lang (Grenze 1 MB)' },
  runFailed: { tr: 'Çalıştırma hatası: {error}', en: 'Run error: {error}', de: 'Fehler beim Ausführen: {error}' },
  feedbackUnavailable: {
    tr: 'Şu an geri bildirim verilemiyor, lütfen tekrar dene.',
    en: "I can't give feedback right now, please try again.",
    de: 'Ich kann gerade kein Feedback geben, bitte versuch es noch einmal.',
  },
  chatUnavailable: {
    tr: 'Şu an cevap verilemiyor, lütfen tekrar dene.',
    en: "I can't answer right now, please try again.",
    de: 'Ich kann gerade nicht antworten, bitte versuch es noch einmal.',
  },
  hintUnavailable: {
    tr: 'Şu an ipucu üretilemiyor, lütfen birazdan tekrar dene.',
    en: "I can't make a hint right now, please try again in a moment.",
    de: 'Ich kann gerade keinen Tipp erstellen, bitte versuch es gleich noch einmal.',
  },
  ranMyCode: { tr: 'Kodumu çalıştırdım.', en: 'I ran my code.', de: 'Ich habe meinen Code ausgeführt.' },
  lessonExplainRequest: {
    tr: 'Bu kartı bana farklı bir şekilde anlatır mısın?',
    en: 'Could you explain this card to me in a different way?',
    de: 'Kannst du mir diese Karte anders erklären?',
  },
  kodaBusy: {
    tr: "Koda'ya kısa sürede çok soru soruldu. Birkaç dakika sonra tekrar dene.",
    en: 'Koda got a lot of questions in a short time. Try again in a few minutes.',
    de: 'Koda hat in kurzer Zeit viele Fragen bekommen. Versuch es in ein paar Minuten noch einmal.',
  },
};

/** The message in `lang` (Turkish if missing), with {placeholders} filled in. */
function t(lang, key, params = {}) {
  const entry = MESSAGES[key];
  if (!entry) return key;
  const text = entry[lang] || entry[DEFAULT_LANGUAGE];
  return text.replace(/\{(\w+)\}/g, (m, name) => (name in params ? String(params[name]) : m));
}

module.exports = { LANGUAGES, DEFAULT_LANGUAGE, pickLanguage, language, t, MESSAGES };
