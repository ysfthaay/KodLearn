const test = require('node:test');
const assert = require('node:assert/strict');
const { normalizeLessonRequest, buildLessonSystemPrompt } = require('../src/services/aiTutor');
const { createLimiter } = require('../src/services/rateLimit');

const card = { cardTitle: 'Değeri değiştirmek', cardText: 'int puan = 10; puan = 25;' };

test('requests are normalised and capped', () => {
  const r = normalizeLessonRequest({ ...card, mode: 'hack', question: 'x'.repeat(5000), history: [
    { role: 'user', content: 'a' }, { role: 'model', content: 'b' }, { role: 'user', content: '' }, 'junk',
  ] });
  assert.equal(r.mode, 'explain', 'unknown modes fall back to explain');
  assert.equal(r.question.length, 600);
  assert.deepEqual(r.history, [{ role: 'user', content: 'a' }, { role: 'assistant', content: 'b' }]);
  assert.equal(normalizeLessonRequest({ cardText: 'y'.repeat(9000) }).card.length, 4000);
});

test('the prompt carries the card, the mode and the language', () => {
  const explain = buildLessonSystemPrompt(normalizeLessonRequest({ ...card, mode: 'explain' }), { lang: 'en' });
  assert.match(explain, /Değeri değiştirmek/);
  assert.match(explain, /int puan = 10/);
  assert.match(explain, /farklı ve daha basit/);
  assert.match(explain, /Always reply in English only\./);

  const check = buildLessonSystemPrompt(normalizeLessonRequest({ ...card, mode: 'check', prompt: 'Değişken nedir?' }), { lang: 'tr' });
  assert.match(check, /not vermeden/);
  assert.match(check, /Değişken nedir\?/);
  assert.match(check, /Türkçe konuşuyorsun/);

  for (const mode of ['explain', 'ask', 'check']) {
    const p = buildLessonSystemPrompt(normalizeLessonRequest({ ...card, mode }), {});
    assert.match(p, /çözümü doğrudan verme/, `${mode}: never the solution`);
    assert.match(p, /problemlerinin çözüm kodunu yazma/);
  }
});

test('the plain style reaches lesson Koda too', () => {
  const p = buildLessonSystemPrompt(normalizeLessonRequest(card), { style: { tone: 'plain', length: 'short' } });
  assert.match(p, /Emoji, ünlem/);
  assert.match(p, /en fazla 2-3 cümle/);
});

test('the limiter allows max calls per window, per learner', () => {
  let clock = 0;
  const allow = createLimiter({ max: 2, windowMs: 1000, now: () => clock });
  assert.equal(allow('a'), true);
  assert.equal(allow('a'), true);
  assert.equal(allow('a'), false);
  assert.equal(allow('b'), true, 'other learners are not affected');
  clock = 1001;
  assert.equal(allow('a'), true, 'the window slides');
});
