const test = require('node:test');
const assert = require('node:assert/strict');
const { pickLanguage, t, MESSAGES, LANGUAGES } = require('../src/i18n');
const { getProblem, PROBLEMS } = require('../src/data/problems');
const { gradeDetails, PASS_THRESHOLD } = require('../src/services/grader');
const { buildTutorSystemPrompt, buildHintSystemPrompt, hintSchema } = require('../src/services/aiTutor');

const passes = (expected, actual, lang) => gradeDetails(expected, actual, lang).score >= PASS_THRESHOLD;

test('language from Accept-Language, Turkish as the fallback', () => {
  assert.equal(pickLanguage('en'), 'en');
  assert.equal(pickLanguage('de-DE,de;q=0.9,en;q=0.8'), 'de');
  assert.equal(pickLanguage('fr-FR,en;q=0.5'), 'en');
  assert.equal(pickLanguage('fr-FR'), 'tr');
  assert.equal(pickLanguage(undefined), 'tr');
});

test('every server message exists in every language', () => {
  for (const [key, entry] of Object.entries(MESSAGES)) {
    for (const lang of LANGUAGES) assert.ok(entry[lang], `${key}.${lang}`);
  }
  assert.equal(t('de', 'runFailed', { error: 'x' }), 'Fehler beim Ausführen: x');
  assert.equal(t('fr', 'codeEmpty'), 'Kod boş olamaz.');
});

test('problems in the learner language; ids, chapter and difficulty unchanged', () => {
  for (const lang of ['en', 'de']) {
    for (const p of PROBLEMS) {
      const x = getProblem(p.id, lang);
      assert.equal(x.id, p.id);
      assert.equal(x.chapter, p.chapter);
      assert.equal(x.difficulty, p.difficulty);
      assert.notEqual(x.description, p.description, `${lang} ${p.id} description`);
      assert.ok(x.concepts.length > 0);
      assert.match(x.expectedOutput, /^[\x00-\x7F]*$/, 'expected output stays ASCII');
    }
  }
  assert.equal(getProblem('7', 'en').expectedOutput, 'Even\n');
  assert.equal(getProblem('7', 'de').expectedOutput, 'Gerade\n');
  assert.equal(getProblem('7').expectedOutput, 'Cift\n');
  assert.equal(getProblem('2', 'en').expectedOutput, '12\n', 'numbers stay the same');
  assert.equal(getProblem('99', 'en'), null);
});

test('grading follows the language', () => {
  assert.ok(passes(getProblem('7', 'en').expectedOutput, 'Even\n', 'en'));
  assert.ok(!passes(getProblem('7', 'en').expectedOutput, 'Cift\n', 'en'), 'Turkish word is wrong in English');
  assert.ok(passes(getProblem('9', 'de').expectedOutput, 'Ergebnis: Bestanden\n', 'de'));
  assert.ok(!passes('Gerade\n', 'Ungerade\n', 'de'));
  // English case folding: Turkish would turn I into ı.
  assert.ok(passes('File written\n', 'FILE WRITTEN\n', 'en'));
});

test('negations in every language block a false match', () => {
  assert.ok(!passes('Prime\n', 'Not Prime\n', 'en'));
  assert.ok(!passes('Not Prime\n', 'Prime\n', 'en'));
  assert.ok(!passes('Primzahl\n', 'Keine Primzahl\n', 'de'));
  assert.ok(!passes('Asal\n', 'Asal Degil\n', 'tr'));
  assert.ok(passes('Prime\n', 'Result: Prime\n', 'en'));
});

test("Koda answers in the learner's language and sees the translated task", () => {
  const en = buildTutorSystemPrompt(getProblem('7', 'en'), '', null, null, 'en');
  assert.match(en, /Always reply in English only\./);
  assert.match(en, /Beklenen çıktı: Even/);
  assert.doesNotMatch(en, /Türkçe konuşuyorsun/);

  const de = buildHintSystemPrompt(getProblem('13', 'de'), { lang: 'de', level: 1 });
  assert.match(de, /Antworte immer nur auf Deutsch/);
  assert.match(de, /"hint" alanı Almanca olmalı/);
  assert.match(de, /Primzahl/);
  assert.match(hintSchema('de').properties.hint.description, /^Almanca/);

  const tr = buildTutorSystemPrompt(getProblem('7'), '', null, null);
  assert.match(tr, /Türkçe konuşuyorsun\./);
  assert.match(tr, /Beklenen çıktı: Cift/);
});
