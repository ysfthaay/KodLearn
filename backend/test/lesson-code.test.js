// Every piece of C in the lessons must compile and run (docs/lessons-plan.md,
// Phase 1), and a challenge must not already be solved by its starting code.
// Reads the lesson sources in content/lessons/ and uses the real runner.
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');
const { gradeDetails, PASS_THRESHOLD } = require('../src/services/grader');

const root = path.join(__dirname, '..', '..', 'content', 'lessons');
const blocks = [];
for (const lang of fs.existsSync(root) ? fs.readdirSync(root) : []) {
  for (const file of fs.readdirSync(path.join(root, lang)).filter((f) => f.endsWith('.json'))) {
    const { topics } = JSON.parse(fs.readFileSync(path.join(root, lang, file), 'utf8'));
    for (const [id, lesson] of Object.entries(topics)) {
      lesson.cards.forEach((card, c) => card.blocks.forEach((b, i) => {
        if (['code', 'runnable', 'challenge'].includes(b.type)) blocks.push({ where: `${lang} ${id} card ${c + 1} block ${i + 1}`, lang, ...b });
      }));
    }
  }
}

test('there is lesson code to check', () => assert.ok(blocks.length > 0));

for (const b of blocks) {
  test(`compiles and runs: ${b.where} (${b.type})`, async () => {
    const result = await runCode(b.code, '', b.lang);
    assert.equal(result.status, 'SUCCESS', `${b.where}: ${result.error}`);
    if (b.type === 'challenge') {
      const { score } = gradeDetails(b.expectedOutput, result.output || '', b.lang);
      assert.ok(score < PASS_THRESHOLD, `${b.where}: the starting code already prints the expected output`);
    }
  });
}
