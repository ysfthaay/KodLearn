const test = require('node:test');
const assert = require('node:assert/strict');
const { gradeOutput, gradeDetails, PASS_THRESHOLD } = require('../src/services/grader');
const { PROBLEMS, CHAPTERS, getProblem } = require('../src/data/problems');

test('exact and whitespace-normalised matches score 100', () => {
  assert.equal(gradeOutput('12\n', '12\n'), 100);
  assert.equal(gradeOutput('12\n', '12'), 100);
  assert.equal(gradeOutput('1 2 3 \n', '1  2 3\r\n'), 100);
});

test('case-insensitive match uses the Turkish locale', () => {
  assert.equal(gradeOutput('Cift\n', 'cift'), 98);
  assert.equal(gradeOutput('İşaret', 'işaret'), 98);
});

test('expected answer inside decorated output passes', () => {
  assert.equal(gradeOutput('12\n', 'Sonuç: 12\n'), 95);
  assert.ok(gradeOutput('12\n', '120\n') < PASS_THRESHOLD);
});

test('negation guard: "Asal Degil" never passes for "Asal"', () => {
  assert.ok(gradeOutput('Asal\n', 'Asal Degil\n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Asal\n', 'Asal Değil\n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Gecti\n', 'Kaldi\n') < PASS_THRESHOLD);
});

test('near misses are capped below the pass threshold', () => {
  assert.ok(gradeOutput('Merhaba Dunya!\n', 'Merhaba Dunya\n') < PASS_THRESHOLD);
  assert.equal(gradeOutput('abc', ''), 0);
});

test('catalog: 30 problems, unique ids, 2/2/1 per chapter', () => {
  assert.equal(PROBLEMS.length, 30);
  assert.equal(new Set(PROBLEMS.map((p) => p.id)).size, 30);
  assert.equal(CHAPTERS.length, 6);
  for (const ch of CHAPTERS) {
    assert.deepEqual([ch.Kolay.length, ch.Orta.length, ch.Zor.length], [2, 2, 1]);
  }
});

test('gradeDetails names the check that decided the score', () => {
  assert.deepEqual(gradeDetails('12\n', '12\n'), { score: 100, check: 'exact' });
  assert.deepEqual(gradeDetails('12\n', '12'), { score: 100, check: 'whitespace' });
  assert.deepEqual(gradeDetails('Cift\n', 'cift'), { score: 98, check: 'case' });
  assert.deepEqual(gradeDetails('12\n', 'Sonuç: 12'), { score: 95, check: 'contains' });
  assert.equal(gradeDetails('Asal\n', 'Asal Degil\n').check, 'similarity');
});

test('getProblem ignores prototype keys and non-strings', () => {
  assert.equal(getProblem('5').title, 'Dikdörtgen Çevresi');
  assert.equal(getProblem('__proto__'), null);
  assert.equal(getProblem(5), null);
  assert.equal(getProblem(undefined), null);
});

// Turkish lower-casing turns "I" into "ı": "CIFT" became "cıft" and failed
// against "Cift", and "ASAL DEGIL" became "asal degıl", slipped past the
// negation guard and passed for "Asal".
test('Turkish I/ı: uppercase answers pass, uppercase negations still fail', () => {
  assert.equal(gradeOutput('Cift\n', 'CIFT\n'), 98);
  assert.ok(gradeOutput('Gecti\n', 'GECTI\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('Dosya yazildi\n', 'DOSYA YAZILDI\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('Asal\n', 'ASAL DEGIL\n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Asal\n', 'ASAL DEĞİL\n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Gecti\n', 'KALDI\n') < PASS_THRESHOLD);
});

// Numeric answers: the last number printed must have the answer's value.
test('numeric answers: decorated answers pass, look-alike numbers fail', () => {
  assert.equal(gradeOutput('8\n', 'Sonuç: 8\n'), 95);
  assert.ok(gradeOutput('8\n', '2^3 = 8\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('12\n', '5 + 7 = 12\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('140\n', '140.00\n') >= PASS_THRESHOLD);
  for (const wrong of ['18', 'Sonuç: 18', '8.5', 'Sonuç: 8,5', '-8', '80']) {
    assert.ok(gradeOutput('8\n', wrong + '\n') < PASS_THRESHOLD, wrong);
  }
  for (const wrong of ['-12', 'Sonuç: -12', '12.5', '120']) {
    assert.ok(gradeOutput('12\n', wrong + '\n') < PASS_THRESHOLD, wrong);
  }
});

test('partial scores are the same with Windows and Unix line endings', () => {
  assert.equal(gradeOutput('Cift\n', 'Tek\r\n'), gradeOutput('Cift\n', 'Tek\n'));
});

// A longer output that merely contains the answer's numbers doesn't pass.
test('text answers with numbers: extra numbers in the output do not pass', () => {
  assert.ok(gradeOutput('1 2 3 \n', 'Sonuç: 1 2 3\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('1 2 3 \n', '1 2 3 4 5 6 7 8 9 10 \n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Bulundu: 2\n', 'Sonuç → Bulundu: 2\n') >= PASS_THRESHOLD);
  assert.ok(gradeOutput('Bulundu: 2\n', 'Bulundu: 2 3\n') < PASS_THRESHOLD);
  assert.ok(gradeOutput('Ad: Ali, Not: 85.50\n', 'Kayit -> Ad: Ali, Not: 85.50\n') >= PASS_THRESHOLD);
});
