const test = require('node:test');
const assert = require('node:assert/strict');
const {
  normalizeStyle,
  buildTutorSystemPrompt,
  buildHintSystemPrompt,
  normalizeHintLevel,
  normalizePreviousHints,
  normalizeStep,
} = require('../src/services/aiTutor');
const { getProblem } = require('../src/data/problems');

const problem = getProblem('5');

test('style defaults to warm + normal and ignores unknown values', () => {
  assert.deepEqual(normalizeStyle(undefined), { tone: 'warm', length: 'normal' });
  assert.deepEqual(normalizeStyle({ tone: 'loud', length: 'huge' }), { tone: 'warm', length: 'normal' });
  assert.deepEqual(normalizeStyle({ tone: 'plain', length: 'short' }), { tone: 'plain', length: 'short' });
});

test('warm tone keeps the original encouraging line', () => {
  const p = buildTutorSystemPrompt(problem);
  assert.match(p, /cesaretlendirici ve pozitif/);
  assert.doesNotMatch(p, /Emoji, ünlem, deyim/);
});

test('plain tone asks for literal, emoji-free, one-idea sentences', () => {
  const p = buildTutorSystemPrompt(problem, '', { tone: 'plain' });
  assert.match(p, /Emoji, ünlem, deyim, mecaz/);
  assert.match(p, /Her cümlede tek bir fikir/);
  assert.match(p, /"5\. satır"/);
  assert.doesNotMatch(p, /cesaretlendirici ve pozitif/);
});

test('short length caps the answer; every style still withholds the answer', () => {
  for (const style of [null, { tone: 'plain', length: 'short' }, { tone: 'warm', length: 'short' }]) {
    const p = buildTutorSystemPrompt(problem, '', style);
    assert.match(p, /asla direkt cevabı söylemiyorsun/);
    assert.equal(/en fazla 2-3 cümle/.test(p), style?.length === 'short');
  }
});

test('hint levels: 1 hides the location, 2 gives the line, 3 is concrete without code', () => {
  assert.match(buildHintSystemPrompt(problem, { level: 1 }), /NEREDE olduğunu söyleme/);
  assert.match(buildHintSystemPrompt(problem, { level: 2 }), /hangi satırda olduğunu söyle/);
  assert.match(buildHintSystemPrompt(problem, { level: 3 }), /Düzeltilmiş kodu yazma/);
  assert.doesNotMatch(buildHintSystemPrompt(problem, {}), /İpucu seviyesi/); // classic hint
});

test('earlier hints are passed on so the next one moves forward', () => {
  const p = buildHintSystemPrompt(problem, { level: 2, previousHints: ['Çevre formülünü düşün.'] });
  assert.match(p, /tekrarlama, bir adım ileri git/);
  assert.match(p, /1\. Çevre formülünü düşün\./);
});

test('hint level and previous hints are validated', () => {
  assert.equal(normalizeHintLevel(undefined), null);
  assert.equal(normalizeHintLevel(null), null); // JSON null from the client
  assert.equal(normalizeHintLevel('2'), 2);
  assert.equal(normalizeHintLevel('abc'), null);
  assert.equal(normalizeHintLevel(0), 1);
  assert.equal(normalizeHintLevel(7), 3);
  assert.deepEqual(normalizePreviousHints('x'), []);
  assert.deepEqual(normalizePreviousHints(['a', '', 5, 'b', 'c', 'd']), ['b', 'c', 'd']);
  assert.equal(normalizePreviousHints(['x'.repeat(900)])[0].length, 500);
});

test('current step focuses Koda and is validated', () => {
  const step = 'Dikdörtgenin çevre formülünü hatırla ve çevreyi hesapla.';
  const tutor = buildTutorSystemPrompt(problem, '', null, step);
  assert.match(tutor, /şu adım üzerinde çalışıyor: «Dikdörtgenin çevre formülünü/);
  assert.match(tutor, /sonraki adımları önceden anlatma/);
  assert.match(buildHintSystemPrompt(problem, { level: 1, step }), /«Dikdörtgenin çevre/);
  assert.doesNotMatch(buildTutorSystemPrompt(problem), /adım üzerinde çalışıyor/);
  assert.equal(normalizeStep(42), null);
  assert.equal(normalizeStep('   '), null);
  assert.equal(normalizeStep('a\n  b'), 'a b');
  assert.equal(normalizeStep('x'.repeat(400)).length, 300);
});
