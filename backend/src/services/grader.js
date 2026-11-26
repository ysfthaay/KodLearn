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
//   3. Case-insensitive (Turkish locale):                      98
//   4. Expected appears as a word-bounded substring of actual: 95
//   5. Otherwise, character-similarity ratio (capped at 80):  variable
//
// A negation check blocks (4) when one side contains a Turkish negator
// ("değil", "yok", "kaldı") and the other doesn't, so "Asal" never matches
// "Asal Değil".
// ─────────────────────────────────────────────────────────────────────────────

const PASS_THRESHOLD = 90;

const _NEGATION_WORDS_TR = [
  'değil', 'degil', 'yok', 'hayır', 'hayir', 'kaldı', 'kaldi',
];

function _hasNegation(s, word) {
  return new RegExp(`(?:^|\\W)${word}(?:\\W|$)`, 'u').test(s);
}

function _negationMismatch(eLower, aLower) {
  for (const w of _NEGATION_WORDS_TR) {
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
function gradeDetails(expectedRaw, actualRaw) {
  const e0 = expectedRaw || '';
  const a0 = actualRaw || '';

  // 1) Exact match.
  if (e0 === a0) return { score: 100, check: 'exact' };

  // 2) Whitespace-normalised match (trailing newlines, double spaces, CRLF).
  const eN = e0.replace(/\s+/g, ' ').trim();
  const aN = a0.replace(/\s+/g, ' ').trim();
  if (eN === aN) return { score: 100, check: 'whitespace' };

  // 3) Case-insensitive (Turkish-aware) match.
  const eL = eN.toLocaleLowerCase('tr-TR');
  const aL = aN.toLocaleLowerCase('tr-TR');
  if (eL === aL) return { score: 98, check: 'case' };

  // 4) Expected output appears verbatim inside the actual output, with word
  //    boundaries on both sides: "Sonuç: 12" matches "12", "120" doesn't.
  if (eL.length >= 2 && !_negationMismatch(eL, aL)) {
    const re = new RegExp(`(?:^|\\W)${_escRe(eL)}(?:\\W|$)`, 'u');
    if (re.test(aL)) return { score: 95, check: 'contains' };
  }

  // 5) Fallback: character-similarity ratio, capped at 80 so a near-miss
  //    never crosses the pass threshold by accident.
  const maxLen = Math.max(e0.length, a0.length) || 1;
  let matches = 0;
  for (let i = 0; i < Math.min(e0.length, a0.length); i++) {
    if (e0[i] === a0[i]) matches++;
  }
  return { score: Math.min(80, Math.round((matches / maxLen) * 100)), check: 'similarity' };
}

function gradeOutput(expectedRaw, actualRaw) {
  return gradeDetails(expectedRaw, actualRaw).score;
}

module.exports = { gradeOutput, gradeDetails, PASS_THRESHOLD };
