// Every piece of C in the lessons must compile and run (docs/lessons-plan.md,
// Phase 1), a challenge must not already be solved by its starting code, a
// predict block's stored output must be the real one, and a fill-the-gap
// block must compile with its answers filled in (Phase 2).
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
        if (['code', 'runnable', 'challenge', 'predict', 'fillGap', 'trace'].includes(b.type)) blocks.push({ where: `${lang} ${id} card ${c + 1} block ${i + 1}`, lang, ...b });
        // A Parsons problem's lines, in order, must be a working program (Phase 9).
        if (b.type === 'parsons') blocks.push({ where: `${lang} ${id} card ${c + 1} block ${i + 1}`, lang, ...b, code: b.lines.join('\n') });
      }));
    }
  }
}

test('there is lesson code to check', () => assert.ok(blocks.length > 0));

for (const b of blocks) {
  test(`compiles and runs: ${b.where} (${b.type})`, async () => {
    // A fill-the-gap block must work once its first answers are filled in.
    let code = b.code;
    if (b.type === 'fillGap') b.answers.forEach((a) => { code = code.replace('___', a[0]); });
    const result = await runCode(code, '', b.lang);
    assert.equal(result.status, 'SUCCESS', `${b.where}: ${result.error}`);
    if (b.type === 'predict') {
      // The stored output is shown when the runner is unreachable: it must be true.
      const lines = (s) => s.replace(/\r/g, '').split('\n').map((l) => l.trimEnd()).join('\n').trimEnd();
      assert.equal(lines(result.output || ''), lines(b.output), `${b.where}: stored output differs from the real one`);
    }
    if (b.type === 'trace') {
      // A trace can never show output the real program doesn't print (Phase 6).
      const lines = (s) => s.replace(/\r/g, '').split('\n').map((l) => l.trimEnd()).join('\n').trimEnd();
      const traced = b.steps.map((st) => st.out || '').join('');
      assert.equal(lines(traced), lines(result.output || ''), `${b.where}: the trace's output differs from the real one`);
    }
    if (b.type === 'challenge') {
      const { score } = gradeDetails(b.expectedOutput, result.output || '', b.lang);
      assert.ok(score < PASS_THRESHOLD, `${b.where}: the starting code already prints the expected output`);
    }
  });
}
