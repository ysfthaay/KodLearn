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
