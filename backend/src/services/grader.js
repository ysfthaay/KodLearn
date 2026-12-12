// ─────────────────────────────────────────────────────────────────────────────
// Lenient output grading.
//
// A strict character-by-character comparison punishes cosmetic decoration:
// expected "12" vs actual "Sonuç: 12" would score ~10%. That's not how a
// human teacher would grade.
//
// The grader runs cheap checks in priority order. The first one that matches
// wins; the score reflects how close the match is.
//
//   1. Exact byte-for-byte:                                   100
//   2. Whitespace-normalised:                                 100
//   3. Case-insensitive (in the learner's language):          98
//   4. Expected appears as a word-bounded substring of actual: 95
//      (numeric answers: the last number printed must equal it)
//   5. Otherwise, character-similarity ratio (capped at 80):  variable
//
// A negation check blocks (4) when one side contains a negator and the
// other doesn't, so "Asal" never matches "Asal Degil", "Prime" never matches
// "Not Prime" and "Primzahl" never matches "Keine Primzahl". The words of
// every language are checked, whatever the learner's language.
//
// Case folding follows the language: Turkish maps I → ı, which would make
// "FILE WRITTEN" differ from "file written" in English. After lower-casing,
// ı is folded to i in every language: otherwise a Turkish learner's "CIFT"
// became "cıft" and failed against "Cift", and "ASAL DEGIL" became
// "asal degıl", slipped past the negation guard and passed for "Asal".
// ─────────────────────────────────────────────────────────────────────────────

const PASS_THRESHOLD = 90;

const _NEGATION_WORDS = [
  // Turkish
  'değil', 'degil', 'yok', 'hayır', 'hayir', 'kaldı', 'kaldi',
  // English
  'not', 'no', 'failed',
  // German
  'nicht', 'kein', 'keine', 'durchgefallen',
];

const _LOCALES = { tr: 'tr-TR', en: 'en-US', de: 'de-DE' };

function _fold(s, locale) {
  return s.toLocaleLowerCase(locale).replace(/ı/g, 'i');
}

// A purely numeric expected answer, e.g. "8", "120", "78.50".
const _NUMERIC_ANSWER = /^-?\d+(?:[.,]\d+)?$/;
// Every number printed in the output, sign and decimals kept together, so
// "-12" and "12.5" are never mistaken for "12".
const _NUMBER_TOKEN = /-?\d+(?:[.,]\d+)?/g;

// "140.00", "140,00" and "140" are the same value; "12.5" and "12" aren't.
function _numValue(token) {
  return Number(token.replace(',', '.'));
}

function _hasNegation(s, word) {
  return new RegExp(`(?:^|\\W)${word}(?:\\W|$)`, 'u').test(s);
}

const _NEGATION_FOLDED = _NEGATION_WORDS.map((w) => _fold(w, 'tr-TR'));

function _negationMismatch(eLower, aLower) {
  for (const w of _NEGATION_FOLDED) {
    if (_hasNegation(eLower, w) !== _hasNegation(aLower, w)) return true;
  }
  return false;
}

function _escRe(s) {
  return s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

/**
 * Grades `actualRaw` against `expectedRaw` and says which check decided:
 *   { score, check } with check one of
 *   'exact' | 'whitespace' | 'case' | 'contains' | 'similarity'.
 * The editor uses `check` to explain the score in plain words.
 */
// The numbers in two texts, by value and in order, are the same.
function _sameNumbers(e, a) {
  const en = e.match(_NUMBER_TOKEN) || [];
  if (en.length === 0) return true;
  const an = a.match(_NUMBER_TOKEN) || [];
  return en.length === an.length && en.every((x, i) => _numValue(x) === _numValue(an[i]));
}

function gradeDetails(expectedRaw, actualRaw, lang = 'tr') {
  const e0 = expectedRaw || '';
  const a0 = actualRaw || '';

  // 1) Exact match.
  if (e0 === a0) return { score: 100, check: 'exact' };

  // 2) Whitespace-normalised match (trailing newlines, double spaces, CRLF).
  const eN = e0.replace(/\s+/g, ' ').trim();
  const aN = a0.replace(/\s+/g, ' ').trim();
  if (eN === aN) return { score: 100, check: 'whitespace' };

  // 3) Case-insensitive match, folded the way the learner's language does it.
  const locale = _LOCALES[lang] || _LOCALES.tr;
  const eL = _fold(eN, locale);
  const aL = _fold(aN, locale);
  if (eL === aL) return { score: 98, check: 'case' };

  // 4) The answer is there, just decorated ("Sonuç: 12", "Ogrenci Gecti").
  if (!_negationMismatch(eL, aL)) {
    if (_NUMERIC_ANSWER.test(eL)) {
      // Numeric answers: the LAST number printed must have the answer's
      // value. "Sonuç: 8", "5 + 7 = 12" and "140.00" (for 140) pass;
      // "18", "-12", "12.5", "8.5" and "120" don't.
      const numbers = aL.match(_NUMBER_TOKEN) || [];
      if (numbers.length > 0 &&
          _numValue(numbers[numbers.length - 1]) === _numValue(eL)) {
        return { score: 95, check: 'contains' };
      }
    } else if (eL.length >= 2) {
      // Text answers: whole words inside the output; "Sonuç: Asal" passes.
      // When the answer has numbers, the output's numbers must be exactly
      // those: "Sonuç: 1 2 3" passes for "1 2 3", "1 2 3 4 5" doesn't.
      const re = new RegExp(`(?:^|\\W)${_escRe(eL)}(?:\\W|$)`, 'u');
      if (re.test(aL) && _sameNumbers(eL, aL)) return { score: 95, check: 'contains' };
    }
  }

  // 5) Fallback: character-similarity ratio on the normalised text, so a
  //    Windows "\r\n" doesn't change the score. Capped at 80 so a near-miss
  //    never crosses the pass threshold by accident.
  const maxLen = Math.max(eL.length, aL.length) || 1;
  let matches = 0;
  for (let i = 0; i < Math.min(eL.length, aL.length); i++) {
    if (eL[i] === aL[i]) matches++;
  }
  return { score: Math.min(80, Math.round((matches / maxLen) * 100)), check: 'similarity' };
}

function gradeOutput(expectedRaw, actualRaw, lang = 'tr') {
  return gradeDetails(expectedRaw, actualRaw, lang).score;
}

module.exports = { gradeOutput, gradeDetails, PASS_THRESHOLD };
