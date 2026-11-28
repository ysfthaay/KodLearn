// Verified practice (docs/next-steps-plan.md, Phase 4): the checker keeps
// only what real gcc confirms. Hand-written good and bad variations.
const test = require('node:test');
const assert = require('node:assert/strict');
const { runCode } = require('../src/services/codeRunner');
const { checkVariation } = require('../src/services/practiceCheck');

const prog = (body) => `#include <stdio.h>\n\nint main() {\n${body}\n    return 0;\n}`;

test('a prediction with the real output and one matching option is kept', async () => {
  const b = { type: 'predict', code: prog('    printf("%d\\n", 7 / 2);'), output: '3\n', options: ['3', '3.5', '4'] };
  assert.deepEqual(await checkVariation(b, runCode), []);
});

test('a prediction with a wrong stored output is dropped', async () => {
  const b = { type: 'predict', code: prog('    printf("%d\\n", 7 % 3);'), output: '2\n', options: ['1', '2', '3'] };
  const p = await checkVariation(b, runCode);
  assert.match(p[0], /stored output is wrong \(real: "1\\n"\)/);
});

test('a prediction whose options repeat or don\'t include the answer is dropped before compiling', async () => {
  let calls = 0;
  const run = async () => { calls++; return { status: 'SUCCESS', output: '3\n' }; };
  assert.deepEqual(await checkVariation({ type: 'predict', code: prog(''), output: '3\n', options: ['3', '3', '4'] }, run), ['options repeat']);
  assert.deepEqual(await checkVariation({ type: 'predict', code: prog(''), output: '3\n', options: ['1', '2', '4'] }, run), ['exactly one option must be the output']);
  assert.equal(calls, 0);
});

test('a fill-the-gap whose every answer compiles is kept; a wrong answer is caught', async () => {
  const code = '#include <stdio.h>\n\nint main() {\n    for (int i = 0; i < 3; ___) {\n        ___("%d\\n", i);\n    }\n    return 0;\n}';
  const ok = { type: 'fillGap', code, answers: [['i++', 'i += 1'], ['printf']], hints: ['Count up.', 'The print function.'] };
  assert.deepEqual(await checkVariation(ok, runCode), []);
  const bad = { ...ok, answers: [['i++'], ['printf', 'print']] };
  assert.match((await checkVariation(bad, runCode))[0], /answer "print" for gap 2 doesn't work/);
});

test('spot the bug: kept when the fix works and the bug matters', async () => {
  const b = {
    type: 'spotBug',
    code: prog('    int x = 5;\n    printf("%d\\n", x)'),
    bugLine: 5,
    fix: 'printf("%d\\n", x);',
    explanation: 'The `;` is missing.',
  };
  assert.deepEqual(await checkVariation(b, runCode), []);
});

test('spot the bug: dropped when the "bug" changes nothing or the fix doesn\'t work', async () => {
  const same = { type: 'spotBug', code: prog('    int x = 5;\n    printf("%d\\n", x);'), bugLine: 4, fix: 'int x = 5 ;', explanation: 'x' };
  assert.deepEqual(await checkVariation(same, runCode), ['the bug changes nothing']);
  const broken = { type: 'spotBug', code: prog('    int x = 5\n    printf("%d\\n", x);'), bugLine: 4, fix: 'int x = 5', explanation: 'x' };
  assert.deepEqual(await checkVariation(broken, runCode), ['fix must change the bug line']);
  const stillBroken = { ...broken, fix: 'int x == 5;' };
  assert.match((await checkVariation(stillBroken, runCode))[0], /the fixed program doesn't work/);
});

test('reading input, copies and missing main are dropped', async () => {
  const run = async () => ({ status: 'SUCCESS', output: '1\n' });
  const reads = { type: 'predict', code: prog('    int n; scanf("%d", &n);'), output: '1\n', options: ['1', '2', '3'] };
  assert.deepEqual(await checkVariation(reads, run), ['reads input']);
  const copy = { type: 'predict', code: prog('    printf("1\\n");'), output: '1\n', options: ['1', '2', '3'] };
  assert.deepEqual(await checkVariation(copy, run, [require('../src/services/practiceCheck').norm(copy.code)]), ['a copy of an exercise already there']);
  assert.deepEqual(await checkVariation({ ...copy, code: 'void f() {}' }, run), ['no main']);
});

const { practicePrompt, practiceSchema, toBlock } = require('../src/services/practicePrompt');

test('the request names the card, the type, the language and the rules', () => {
  const card = { title: 'Kalan operatörü', blocks: [{ type: 'text', text: '`%` bölmeden kalanı verir.' }] };
  const block = { type: 'predict', code: 'int main() {}', output: '2\n', options: ['2', '3', '4'] };
  const prompt = practicePrompt(card, block, 'tr', 6);
  assert.match(prompt, /"Kalan operatörü"/);
  assert.match(prompt, /bölmeden kalanı/);
  assert.match(prompt, /Write 6 NEW exercises of the same type \("predict"\)/);
  assert.match(prompt, /in Turkish/);
  assert.match(prompt, /No keyboard input/);
  assert.match(prompt, /"options"/);
  assert.match(practicePrompt(card, { ...block, type: 'spotBug' }, 'de', 2), /German[\s\S]*"bugLine"/);
});

test('the answer shape: every field required; line hints become a map', () => {
  const T = { STRING: 'string', INTEGER: 'integer', ARRAY: 'array', OBJECT: 'object' };
  const schema = practiceSchema('spotBug', T);
  assert.deepEqual(schema.items.required, ['code', 'bugLine', 'fix', 'explanation', 'lineHints']);
  assert.deepEqual(
    toBlock('spotBug', { code: 'x', bugLine: 2, fix: 'y', explanation: 'z', lineHints: [{ line: 1, hint: 'fine' }] }),
    { type: 'spotBug', code: 'x', bugLine: 2, fix: 'y', explanation: 'z', lineHints: { 1: 'fine' } },
  );
});

const { fixedLine } = require('../src/services/practiceCheck');

test('a fix keeps the braces of the line it replaces', () => {
  assert.equal(fixedLine('    if (x = 0) {', 'if (x == 0)'), '    if (x == 0) {');
  assert.equal(fixedLine('    } else if (x = 1) {', 'else if (x == 1)'), '    } else if (x == 1) {');
  assert.equal(fixedLine('    printf("%d", x)', 'printf("%d", x);'), '    printf("%d", x);');
});
