// Topic playgrounds (docs/lessons-plan.md, Phase 8): the struct layout rule
// and the expression evaluator in content/playgrounds.mjs (mirrored in the
// app's lib/logic/) must agree with real gcc, for fixed samples and for
// every structLayout and precedence block in the lessons.
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { pathToFileURL } = require('node:url');
const { runCode } = require('../src/services/codeRunner');

const load = () => import(pathToFileURL(path.join(__dirname, '../../content/playgrounds.mjs')).href);

const root = path.join(__dirname, '..', '..', 'content', 'lessons', 'tr');
const lessonBlocks = (type) => {
  const found = [];
  for (const file of fs.existsSync(root) ? fs.readdirSync(root).filter((f) => f.endsWith('.json')) : []) {
    const { topics } = JSON.parse(fs.readFileSync(path.join(root, file), 'utf8'));
    for (const [id, lesson] of Object.entries(topics)) {
      lesson.cards.forEach((card, c) => card.blocks.forEach((b) => { if (b.type === type) found.push({ where: `${id} card ${c + 1}`, ...b }); }));
    }
  }
  return found;
};

const samples = [
  { where: 'sample: char int char', name: 'a', fields: [{ type: 'char', name: 'x' }, { type: 'int', name: 'y' }, { type: 'char', name: 'z' }] },
  { where: 'sample: int char char', name: 'b', fields: [{ type: 'int', name: 'y' }, { type: 'char', name: 'x' }, { type: 'char', name: 'z' }] },
  { where: 'sample: double after char', name: 'c', fields: [{ type: 'char', name: 'x' }, { type: 'double', name: 'd' }] },
  { where: 'sample: arrays and pointers', name: 'd', fields: [{ type: 'char[10]', name: 'ad' }, { type: 'int', name: 'yas' }, { type: 'char *', name: 'p' }, { type: 'short', name: 's' }] },
  { where: 'sample: float and long', name: 'e', fields: [{ type: 'float', name: 'f' }, { type: 'long', name: 'l' }, { type: 'char', name: 'c' }] },
];

for (const b of [...samples, ...lessonBlocks('structLayout')]) {
  test(`struct layout matches gcc: ${b.where}`, async () => {
    const { structLayout, structProgram } = await load();
    const layout = structLayout(b.fields);
    const result = await runCode(structProgram(b), '', 'tr');
    assert.equal(result.status, 'SUCCESS', result.error);
    const expected = [...layout.fields.map((f) => f.offset), layout.size].join('\n');
    assert.equal(result.output.trim(), expected);
  });
}

const expressions = ['2 + 3 * 4', '(2 + 3) * 4', '10 - 4 - 3', '7 / 2 * 2', '-7 / 2', '-7 % 3', '7 % -3', '1 + 2 < 4 == 1', '2 * (3 + (4 - 1)) % 5'];
for (const e of [...expressions, ...lessonBlocks('precedence').flatMap((b) => b.expressions)]) {
  test(`expression evaluates like gcc: ${e}`, async () => {
    const { evalExpr } = await load();
    const result = await runCode(`#include <stdio.h>\n\nint main() {\n    printf("%d\\n", ${e});\n    return 0;\n}`, '', 'tr');
    assert.equal(result.status, 'SUCCESS', result.error);
    assert.equal(String(evalExpr(e)), result.output.trim());
  });
}

test('the checker catches broken playgrounds', async () => {
  const { checkPlayground } = await load();
  const errors = [];
  checkPlayground('a', { type: 'printfBench', formats: ['%d %d'] }, errors);
  checkPlayground('b', { type: 'loopSlider', variable: 'i', start: 0, end: 5, step: 0, op: '<' }, errors);
  checkPlayground('c', { type: 'ifFlow', variable: 'n', min: 0, max: 10, value: 20, branches: [{ cond: 'n > 5', then: 'x' }], else: 'y' }, errors);
  checkPlayground('d', { type: 'precedence', expressions: ['2 +'] }, errors);
  checkPlayground('e', { type: 'structLayout', name: 's', fields: [{ type: 'bool', name: 'b' }, { type: 'int', name: 'i' }] }, errors);
  for (const part of ['isn\'t one conversion', 'step not 0', 'a value between them', 'should look like', 'can\'t evaluate', 'can\'t size type']) {
    assert.ok(errors.some((x) => x.includes(part)), `expected an error about: ${part}\n${errors.join('\n')}`);
  }
});
