// Compiler error help (docs/next-steps-plan.md, Phase 1). Real compiler,
// real messages: Apple clang on macOS, GCC in the Docker image, so both
// sets of patterns are checked.
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');
const { errorHelp } = require('../src/services/errorHelp');

const cases = require('./fixtures/compile-errors.json');

for (const c of cases) {
  test(`help for ${c.kind}${c.line ? ` (line ${c.line})` : ''}: ${c.code.split('\n').find((l) => /\S/.test(l) && !l.startsWith('#'))}`, async () => {
    const r = await runCode(c.code);
    const first = (r.help || [])[0];
    assert.ok(first, `no help at all; the compiler said:\n${r.error || r.warnings}`);
    assert.equal(first.kind, c.kind, `the compiler said:\n${r.error || r.warnings}`);
    if (c.line) assert.equal(first.line, c.line);
    else assert.equal(first.line, undefined);
  });
}

test('the library header and the name are filled in', async () => {
  const r = await runCode('int main() {\n    double d = sqrt(2.0);\n    return d > 1 ? 0 : 1;\n}');
  assert.deepEqual(
    { kind: r.help[0].kind, name: r.help[0].name, header: r.help[0].header },
    { kind: 'missing-include', name: 'sqrt', header: 'math.h' },
  );
});

test('a warning is marked as one when the program still runs', async () => {
  const r = await runCode('#include <stdio.h>\n\nint main() {\n    int x = 3;\n    if (x = 5) {\n        printf("five\\n");\n    }\n    return 0;\n}');
  assert.equal(r.status, 'SUCCESS');
  assert.equal(r.output, 'five\n');
  assert.deepEqual(r.help, [{ kind: 'assign-in-condition', line: 5, warning: true }]);
  assert.match(r.warnings, /warning/);
});

test('a program without problems gets no help and no warnings', async () => {
  const r = await runCode('#include <stdio.h>\n\nint main() {\n    printf("ok\\n");\n    return 0;\n}');
  assert.deepEqual(r.help, []);
  assert.equal(r.warnings, null);
});

test("gcc's typographic quotes are understood", () => {
  const help = errorHelp("main.c:5:27: error: ‘toplam’ undeclared (first use in this function)", 'x\nx\nx\nx\nprintf("%d", toplam);');
  assert.deepEqual(help, [{ kind: 'undeclared', line: 5, name: 'toplam' }]);
});

test('side-effect warnings of a failed compile are ignored', () => {
  // clang guesses `tmpnam` for an undeclared name, then warns about tmpnam.
  const out = [
    "main.c:5:27: error: use of undeclared identifier 'toplam'; did you mean 'tmpnam'?",
    "main.c:5:20: warning: format specifies type 'int' but the argument has type 'char *(*)(char *)' [-Wformat]",
  ].join('\n');
  assert.deepEqual(errorHelp(out, ''), [{ kind: 'undeclared', line: 5, name: 'toplam' }]);
});

// Lesson code should run quietly: help appears for the learner's mistakes,
// not for the examples. A few blocks show a mistake on purpose.
const ON_PURPOSE = new Set([
  // ch1-t3 card 8 explains uninitialized variables with a quiz only; none run.
]);

test('lesson examples compile without warnings', async () => {
  const root = path.join(__dirname, '..', '..', 'content', 'lessons', 'tr');
  const noisy = [];
  for (const file of fs.readdirSync(root).filter((f) => f.endsWith('.json'))) {
    const { topics } = JSON.parse(fs.readFileSync(path.join(root, file), 'utf8'));
    for (const [id, lesson] of Object.entries(topics)) {
      for (const [c, card] of lesson.cards.entries()) {
        for (const [b, block] of card.blocks.entries()) {
          // Blocks a learner runs as written; spot-the-bug code is only read.
          if (!['runnable', 'predict', 'trace', 'code'].includes(block.type)) continue;
          const where = `${id} card ${c + 1} block ${b + 1}`;
          if (ON_PURPOSE.has(where)) continue;
          const r = await runCode(block.code);
          if (r.help && r.help.length) noisy.push(`${where}: ${r.help.map((h) => h.kind).join(', ')}`);
        }
      }
    }
  }
  assert.deepEqual(noisy, []);
});
