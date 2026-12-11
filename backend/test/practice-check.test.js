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
  const ok = { type: 'fillGap', code, answers: [['i++', 'i += 1'], ['printf']], hints: ['Count up.', 'It writes to the screen.'] };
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
  assert.deepEqual(schema.items.required, ['code', 'bugLine', 'fixLine', 'fix', 'explanation', 'lineHints']);
  assert.deepEqual(
    toBlock('spotBug', { code: 'x', bugLine: 2, fixLine: 2, fix: 'y', explanation: 'z', lineHints: [{ line: 1, hint: 'fine' }] }),
    { type: 'spotBug', code: 'x', bugLine: 2, fix: 'y', explanation: 'z', lineHints: { 1: 'fine' } },
    'fixLine only when the fix belongs on another line',
  );
  assert.equal(toBlock('spotBug', { code: 'x', bugLine: 5, fixLine: 4, fix: 'int y = 1;', explanation: 'z', lineHints: [] }).fixLine, 4);
  assert.deepEqual(practiceSchema('predict', T, { typedAnswer: true }).items.required, ['code', 'output']);
});

test('the request follows the lesson\'s exercise: a typed prediction, a fill-the-gap that reads input', () => {
  const card = { title: 'Değişkenler', blocks: [] };
  const typedPrompt = practicePrompt(card, { type: 'predict', code: 'int main() {}', output: '10\n' }, 'tr', 4);
  assert.doesNotMatch(typedPrompt, /"options"/);
  const reads = { type: 'fillGap', code: 'int main() { float b; scanf("%___", ___b); }', answers: [['f'], ['&']], hints: ['a', 'b'] };
  assert.match(practicePrompt(card, reads, 'tr', 4), /may read input with scanf/);
  assert.doesNotMatch(practicePrompt(card, reads, 'tr', 4), /No keyboard input/);
});

test('a typed prediction needs no options', async () => {
  const b = { type: 'predict', code: prog('    int s = 3;\n    s = s * 2;\n    printf("%d\\n", s);'), output: '6\n' };
  assert.deepEqual(await checkVariation(b, runCode), []);
});

test('spot the bug: a fix on another line, or a fix that adds a line', async () => {
  const constant = {
    type: 'spotBug',
    code: prog('    const int hiz = 120;\n    hiz = 140;\n    printf("%d\\n", hiz);'),
    bugLine: 5,
    fixLine: 4,
    fix: 'int hiz = 120;',
    explanation: '`const` can\'t change.',
  };
  assert.deepEqual(await checkVariation(constant, runCode), []);
  const loop = {
    type: 'spotBug',
    code: prog('    char k[] = "ev";\n    char *p = k;\n    while (*p != \'\\0\') {\n        printf("%c", *p);\n    }\n    printf("\\n");'),
    bugLine: 7,
    fix: 'printf("%c", *p);\np++;',
    explanation: '`p` never moves on.',
  };
  assert.match(require('../src/services/practiceCheck').fixedProgram(loop), /        printf\("%c", \*p\);\n        p\+\+;\n    \}/);
  assert.deepEqual(await checkVariation(loop, runCode), []);
  assert.deepEqual(await checkVariation({ ...constant, fixLine: 40 }, runCode), ['fixLine out of range']);
});

test('a spot-the-bug may read input like its lesson (a missing & in scanf)', async () => {
  const b = {
    type: 'spotBug',
    code: '#include <stdio.h>\n\nint main() {\n    int n = 0;\n    scanf("%d", n);\n    printf("%d\\n", n * 2);\n    return 0;\n}',
    bugLine: 5,
    fix: 'scanf("%d", &n);',
    explanation: '`scanf` needs the address: `&n`.',
  };
  assert.deepEqual(await checkVariation(b, runCode), []);
});

test('a fill-the-gap may read input like its lesson; it is checked with input typed in', async () => {
  const b = {
    type: 'fillGap',
    code: '#include <stdio.h>\n\nint main() {\n    float boy = 0;\n    scanf("%___", ___boy);\n    printf("%.2f\\n", boy);\n    return 0;\n}',
    answers: [['f'], ['&']],
    hints: ['The letter you print it with.', 'Where the variable lives.'],
  };
  assert.deepEqual(await checkVariation(b, runCode), []);
});

const { fixedLine } = require('../src/services/practiceCheck');

test('a fix keeps the braces of the line it replaces', () => {
  assert.equal(fixedLine('    if (x = 0) {', 'if (x == 0)'), '    if (x == 0) {');
  assert.equal(fixedLine('    } else if (x = 1) {', 'else if (x == 1)'), '    } else if (x == 1) {');
  assert.equal(fixedLine('    printf("%d", x)', 'printf("%d", x);'), '    printf("%d", x);');
});

const { classifyGeminiError } = require('../src/services/practicePrompt');

test('Gemini errors: a dropped connection is "offline" (retried, then the run stops)', () => {
  assert.deepEqual(classifyGeminiError('[GoogleGenerativeAI Error]: Error fetching from https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent: fetch failed'), { kind: 'offline' });
  assert.deepEqual(classifyGeminiError('read ECONNRESET'), { kind: 'offline' });
  assert.deepEqual(classifyGeminiError('Invalid JSON payload'), { kind: 'other' });
});

test('Gemini errors: a short 429 and "busy" are waited out; a 429 for hours is the daily quota', () => {
  const perMinute = '[429 Too Many Requests] You exceeded your current quota. Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_requests, limit: 10 [{"quotaId":"GenerateRequestsPerMinutePerProjectPerModel-FreeTier"}] Please retry in 41.2s.';
  assert.deepEqual(classifyGeminiError(perMinute), { kind: 'wait', waitMs: 43200 });
  assert.deepEqual(classifyGeminiError('[429] quota {"retryDelay":"30s"}'), { kind: 'wait', waitMs: 32000 });
  assert.deepEqual(classifyGeminiError('[429] quota exceeded'), { kind: 'wait', waitMs: 60000 });
  // The text names the per-day quota even for the per-minute limit; the
  // generator decides "daily" only after several 429s in a row.
  const namesDaily = '[429 Too Many Requests] Quota exceeded [{"quotaId":"GenerateRequestsPerDayPerProjectPerModel-FreeTier"}] Please retry in 20s.';
  assert.deepEqual(classifyGeminiError(namesDaily), { kind: 'wait', waitMs: 22000 });
  assert.deepEqual(classifyGeminiError('[429 Too Many Requests] You exceeded your current quota. Please retry in 60952.4s.'), { kind: 'daily' });
  assert.deepEqual(classifyGeminiError('[503 Service Unavailable] This model is currently experiencing high demand.'), { kind: 'busy' });
  assert.deepEqual(classifyGeminiError('API key not valid'), { kind: 'other' });
});

const { givesAway, equivalents, widenAnswers } = require('../src/services/practiceCheck');

test('a hint that says the answer is dropped; a clue is fine', async () => {
  const b = { type: 'fillGap', code: prog('    ___ x = 1.5;\n    printf("%.1f\\n", x);'), answers: [['float']], hints: ['Ondalıklı sayı için `float` kullan.'] };
  assert.deepEqual(await checkVariation(b, async () => ({ status: 'SUCCESS', output: '1.5\n' })), ['a hint gives the answer away']);
  assert.equal(givesAway('Ondalıklı bir sayı tutan tür.', 'float'), false);
  assert.equal(givesAway('Sayacı bir artır: i++ gibi.', 'i++'), true);
  assert.equal(givesAway('Bir tamsayı (integer) tutar.', 'int'), false, 'whole words only');
});

test('equivalent answers the compiler confirms are accepted too', async () => {
  assert.deepEqual(equivalents('i++'), ['i++', '++i', 'i += 1', 'i = i + 1']);
  assert.deepEqual(equivalents('float'), ['double']);
  const code = '#include <stdio.h>\n\nint main() {\n    ___ x = 2.5;\n    for (int i = 0; i < 2; ___) {\n        printf("%.1f\\n", x * i);\n    }\n    return 0;\n}';
  const b = await widenAnswers({ type: 'fillGap', code, answers: [['float'], ['i++']], hints: ['Ondalıklı tür.', 'Sayaç bir artar.'] }, runCode);
  assert.deepEqual(b.answers, [['float', 'double'], ['i++', '++i', 'i += 1', 'i = i + 1']]);
});
