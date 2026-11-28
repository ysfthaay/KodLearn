// A learner's program must not see the server's secrets (the Gemini key
// loaded from .env lives in process.env). Runs real gcc, like lesson-code.
const test = require('node:test');
const assert = require('node:assert/strict');
const { runCode } = require('../src/services/codeRunner');

const PROGRAM = `#include <stdio.h>
#include <stdlib.h>

int main() {
    const char *names[] = {"GEMINI_API_KEY", "Gemini_API_Key", "KODLEARN_TEST_SECRET"};
    for (int i = 0; i < 3; i++) {
        const char *v = getenv(names[i]);
        printf("%s=%s\\n", names[i], v ? v : "(none)");
    }
    return 0;
}`;

test("a program can't read the server's environment", async () => {
  process.env.KODLEARN_TEST_SECRET = 'leak-me';
  process.env.GEMINI_API_KEY = process.env.GEMINI_API_KEY || 'test-key';
  try {
    const result = await runCode(PROGRAM);
    assert.equal(result.status, 'SUCCESS', result.error);
    assert.equal(
      result.output,
      'GEMINI_API_KEY=(none)\nGemini_API_Key=(none)\nKODLEARN_TEST_SECRET=(none)\n',
    );
  } finally {
    delete process.env.KODLEARN_TEST_SECRET;
  }
});

test('the program still gets a working directory of its own', async () => {
  const result = await runCode(`#include <stdio.h>
#include <stdlib.h>
int main() {
    FILE *f = fopen("veri.txt", "r");
    char s[20];
    fgets(s, 20, f);
    printf("%s", s);
    printf("%d\\n", getenv("PATH") != NULL);
    return 0;
}`);
  assert.equal(result.status, 'SUCCESS', result.error);
  assert.equal(result.output, 'KodLearn\n1\n');
});
