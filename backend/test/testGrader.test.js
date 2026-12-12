// Grading with test cases (services/testGrader.js). Needs gcc.
const test = require('node:test');
const assert = require('node:assert/strict');
const { gradeWithTests } = require('../src/services/testGrader');
const { PASS_THRESHOLD } = require('../src/services/grader');
const { PROBLEMS, getProblem } = require('../src/data/problems');

const p2 = getProblem('2');
const SLOW = { timeout: 120000 };

const SOLUTION = `#include <stdio.h>
int main() {
    int a, b;
    scanf("%d %d", &a, &b);
    printf("%d\\n", a + b);
    return 0;
}`;

test('catalog: a problem with tests has visible and hidden ones, and expectedOutput is the first test', () => {
  const withTests = PROBLEMS.filter((x) => x.tests);
  assert.equal(withTests.length, 28, 'every problem but 1 and 29 is graded with tests');
  for (const lang of ['tr', 'en', 'de']) {
    for (const { id } of withTests) {
      const p = getProblem(id, lang);
      assert.ok(p.tests.length >= 5, `${id}: at least 5 tests`);
      assert.ok(p.tests.filter((x) => !x.hidden).length >= 2, `${id}: two visible tests`);
      assert.ok(p.tests.filter((x) => x.hidden).length >= 3, `${id}: three hidden tests`);
      assert.equal(p.expectedOutput, p.tests[0].output, `${id}/${lang}: expectedOutput`);
      assert.ok(!p.tests[0].hidden, `${id}: the first test must be visible`);
      for (const x of p.tests) {
        assert.ok(typeof x.input === 'string' || (x.files && typeof x.files === 'object'), `${id}: input or files`);
        assert.equal(typeof x.output, 'string', `${id}/${lang}: output resolved to the language`);
        assert.ok(x.output.endsWith('\n'), `${id}: outputs end with a newline`);
        assert.match(x.output, /^[\x00-\x7F]*$/, `${id}/${lang}: outputs stay ASCII`);
      }
      // Two visible tests with the same answer can't show that the output
      // depends on the input.
      const shown = p.tests.filter((x) => !x.hidden).map((x) => x.output);
      assert.notEqual(shown[0], shown[1], `${id}: visible tests need different answers`);
    }
  }
  assert.equal(getProblem('7', 'en').tests[0].output, 'Even\n');
  assert.equal(getProblem('7', 'de').tests[0].output, 'Gerade\n');
  assert.equal(getProblem('7').tests[0].output, 'Cift\n');
});

test('problem 2: a correct solution passes every test', SLOW, async () => {
  const r = await gradeWithTests(SOLUTION, p2);
  assert.equal(r.accuracy, 100);
  assert.ok(r.tests.every((x) => x.passed));
  assert.equal(r.result.status, 'SUCCESS');
  assert.equal(r.expectedOutput, '12\n');
});

test('problem 2: printing the answer (printf("12")) does not pass', SLOW, async () => {
  const r = await gradeWithTests('#include <stdio.h>\nint main() {\n    printf("12\\n");\n    return 0;\n}', p2);
  // Same output for every input: the matching test is a coincidence, so
  // nothing passes and the score is 0.
  assert.equal(r.accuracy, 0);
  assert.equal(r.gradeCheck, 'constant');
  assert.equal(r.constantOutput, true);
  assert.deepEqual(r.tests.map((x) => x.passed), [false, false, false, false, false]);
  assert.equal(r.tests[0].coincidental, true);
  // The editor is shown the first visible test that really failed: -3 10 → 7.
  assert.equal(r.expectedOutput, '7\n');
  assert.equal(r.result.output, '12\n');
  assert.match(r.summary, /aynı çıktıyı/);
  assert.equal(r.readsInput, false);
  assert.match(r.summary, /okuma .*yok/);
});

test('reading input but printing a fixed value is told apart from no input at all', SLOW, async () => {
  const code = `#include <stdio.h>
int main() {
    int a, b;
    scanf("%d %d", &a, &b);
    printf("%d\\n", 5 + 7);
    return 0;
}`;
  const r = await gradeWithTests(code, p2);
  assert.equal(r.gradeCheck, 'constant');
  assert.equal(r.readsInput, true);
  assert.match(r.summary, /okuyor ama/);
});

test('a program that computes but gets some inputs wrong keeps the tests it passed', SLOW, async () => {
  // Adds absolute values: right for 5 7 and 0 0, wrong when a number is negative.
  const code = `#include <stdio.h>
#include <stdlib.h>
int main() {
    int a, b;
    scanf("%d %d", &a, &b);
    printf("%d\\n", abs(a) + abs(b));
    return 0;
}`;
  const r = await gradeWithTests(code, p2);
  assert.equal(r.constantOutput, false);
  assert.equal(r.gradeCheck, 'tests');
  assert.deepEqual(r.tests.map((x) => x.passed), [true, false, true, false, false]);
  assert.equal(r.accuracy, 40);
  assert.ok(r.tests.every((x) => !x.coincidental));
});

test('problem 2: answering only the visible examples does not pass', SLOW, async () => {
  const cheat = `#include <stdio.h>
int main() {
    int a, b;
    scanf("%d %d", &a, &b);
    if (a == 5 && b == 7) printf("12\\n");
    else if (a == -3 && b == 10) printf("7\\n");
    return 0;
}`;
  const r = await gradeWithTests(cheat, p2);
  assert.ok(r.accuracy < PASS_THRESHOLD);
  assert.deepEqual(r.tests.map((x) => x.passed), [true, true, false, false, false]);
  // Every visible test passed, so the first one is shown.
  assert.equal(r.expectedOutput, '12\n');
});

test('problem 2: a prompt before the answer and a decimal answer still pass', SLOW, async () => {
  const prompt = `#include <stdio.h>
int main() {
    int a, b;
    printf("Iki sayi girin: ");
    scanf("%d %d", &a, &b);
    printf("Toplam: %d\\n", a + b);
    return 0;
}`;
  assert.ok((await gradeWithTests(prompt, p2)).accuracy >= PASS_THRESHOLD);
  const decimal = `#include <stdio.h>
int main() {
    double a, b;
    scanf("%lf %lf", &a, &b);
    printf("%.1f\\n", a + b);
    return 0;
}`;
  assert.ok((await gradeWithTests(decimal, p2)).accuracy >= PASS_THRESHOLD, '12.0 counts as 12');
});

test('hidden tests never leak: no input or expected output in the response or Koda summary', SLOW, async () => {
  const r = await gradeWithTests('#include <stdio.h>\nint main() {\n    printf("12\\n");\n    return 0;\n}', p2);
  for (const [i, t] of p2.tests.entries()) {
    if (!t.hidden) continue;
    assert.deepEqual(Object.keys(r.tests[i]).sort(), ['hidden', 'passed']); // no coincidental flag either
    const secretIn = t.input.trim();
    const secretOut = t.output.trim();
    assert.ok(!JSON.stringify(r.tests).includes(secretIn), 'hidden input in tests');
    assert.ok(!r.summary.includes(secretIn), 'hidden input in Koda summary');
    assert.ok(!r.summary.includes(`"${secretOut}"`), 'hidden output in Koda summary');
  }
});

test('a compile error stops after the first test', SLOW, async () => {
  const started = Date.now();
  const r = await gradeWithTests('int main() { return 0 }', p2);
  assert.equal(r.result.status, 'COMPILE_ERROR');
  assert.equal(r.accuracy, 0);
  assert.ok(r.tests.every((x) => !x.passed));
  assert.ok(Date.now() - started < 30000);
});

test('an endless loop is stopped once, not once per test', { timeout: 60000 }, async () => {
  const started = Date.now();
  const r = await gradeWithTests('int main() { while (1) {} return 0; }', p2);
  const seconds = (Date.now() - started) / 1000;
  assert.equal(r.result.status, 'RUNTIME_ERROR');
  assert.ok(seconds < 25, `${seconds.toFixed(1)} s`);
});

test('readsInput: the interactive terminal knows which programs wait for input', () => {
  const { readsInput } = require('../src/services/codeRunner');
  for (const code of ['scanf("%d", &a);', 'int c = getchar();', 'fgets(buf, 80, stdin);', 'fscanf(stdin, "%d", &n);']) {
    assert.equal(readsInput(code), true, code);
  }
  for (const code of ['printf("%d", a);', 'int thread(void);', 'puts("scanf yok");', '']) {
    assert.equal(readsInput(code), false, code);
  }
});
