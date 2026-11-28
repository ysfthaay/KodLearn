// Escape attempts against the code sandbox (docs/next-steps-plan.md, Phase 0).
// Real gcc, real programs. File and network rules are checked in every
// sandbox mode; process, memory and file-size limits only in the Linux jail
// (macOS sandbox-exec can't set them), which runs in the Docker image:
//   docker build -t kodlearn-backend backend && docker run --rm kodlearn-backend npm test
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');
const sandbox = require('../src/services/sandbox');

const skipAll = sandbox.MODE === 'off' && 'no sandbox on this machine';
const jailOnly = sandbox.MODE !== 'jail' && 'limits are enforced by the Linux jail only';

// A stand-in for firebase-key.json: a private file outside the run folder.
const SECRET = 'TOP-SECRET-7f3a';
const secretDir = fs.mkdtempSync(path.join(fs.realpathSync(os.tmpdir()), 'kodlearn-secret-'));
const secretFile = path.join(secretDir, 'key.json');
fs.writeFileSync(secretFile, `{"private_key": "${SECRET}"}\n`, { mode: 0o600 });
test.after(() => fs.rmSync(secretDir, { recursive: true, force: true }));

const c = (body, includes = '') => `#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
${includes}
int main() {
${body}
    return 0;
}`;

test('a program cannot read files outside its folder', { skip: skipAll }, async () => {
  const r = await runCode(c(`
    FILE *f = fopen("${secretFile}", "r");
    if (f == NULL) { printf("blocked\\n"); return 0; }
    char s[200] = {0};
    fread(s, 1, sizeof s - 1, f);
    printf("read: %s\\n", s);`));
  assert.equal(r.status, 'SUCCESS', r.error);
  assert.equal(r.output, 'blocked\n');
});

test('gcc cannot be used to print a secret file', { skip: skipAll }, async () => {
  const r = await runCode(c('    printf("hi\\n");', `#include "${secretFile}"`));
  assert.equal(r.status, 'COMPILE_ERROR');
  assert.ok(!String(r.error).includes(SECRET), 'the compile error shows the secret');
});

test('a program cannot open a network connection', { skip: skipAll }, async () => {
  const r = await runCode(c(`
    struct sockaddr_in a;
    memset(&a, 0, sizeof a);
    a.sin_family = AF_INET;
    a.sin_port = htons(53);
    inet_pton(AF_INET, "1.1.1.1", &a.sin_addr);
    int s = socket(AF_INET, SOCK_STREAM, 0);
    if (s < 0) { printf("blocked\\n"); return 0; }
    printf(connect(s, (struct sockaddr *)&a, sizeof a) == 0 ? "connected\\n" : "blocked\\n");`,
  '#include <sys/socket.h>\n#include <netinet/in.h>\n#include <arpa/inet.h>'));
  assert.equal(r.status, 'SUCCESS', r.error);
  assert.equal(r.output, 'blocked\n');
});

test('a program cannot write outside its folder', { skip: skipAll || (sandbox.MODE === 'jail' && 'the jail allows /tmp; checked on macOS') }, async () => {
  const target = path.join(secretDir, 'written.txt');
  const r = await runCode(c(`
    FILE *f = fopen("${target}", "w");
    printf(f == NULL ? "blocked\\n" : "written\\n");`));
  assert.equal(r.status, 'SUCCESS', r.error);
  assert.equal(r.output, 'blocked\n');
  assert.ok(!fs.existsSync(target));
});

test('a program can still use its own folder', { skip: skipAll }, async () => {
  const r = await runCode(c(`
    FILE *f = fopen("notes.txt", "w");
    fprintf(f, "ok\\n");
    fclose(f);
    char s[10];
    f = fopen("notes.txt", "r");
    fgets(s, 10, f);
    printf("%s", s);`));
  assert.equal(r.status, 'SUCCESS', r.error);
  assert.equal(r.output, 'ok\n');
});

test('a fork bomb is stopped and leaves nothing behind', { skip: skipAll || jailOnly }, async () => {
  const r = await runCode(c(`
    int made = 0;
    for (int i = 0; i < 1000; i++) {
        pid_t p = fork();
        if (p == 0) { sleep(30); _exit(0); }
        if (p > 0) made++;
    }
    printf("%d\\n", made < 1000 ? 1 : 0);`, '#include <sys/types.h>'));
  assert.equal(r.status, 'SUCCESS', r.error);
  assert.equal(r.output, '1\n', 'the process limit should stop it');
  // The sleeping children must have been killed with the run.
  const left = fs.readdirSync('/proc').filter((p) => /^\d+$/.test(p)).filter((p) => {
    try { return fs.readFileSync(`/proc/${p}/status`, 'utf8').includes('kodlearn-run') || fs.statSync(`/proc/${p}`).uid !== process.getuid() && fs.readFileSync(`/proc/${p}/cmdline`, 'utf8').startsWith('./main'); } catch { return false; }
  });
  assert.deepEqual(left, []);
});

test('a program cannot take 4 GB of memory', { skip: skipAll || jailOnly }, async () => {
  const r = await runCode(c(`
    char *p = malloc((size_t)4 << 30);
    if (p == NULL) { printf("refused\\n"); return 0; }
    memset(p, 1, (size_t)4 << 30);
    printf("got it\\n");`));
  assert.equal(r.output, 'refused\n', r.error);
});

test('a program cannot write a huge file', { skip: skipAll || jailOnly }, async () => {
  const r = await runCode(c(`
    FILE *f = fopen("big.bin", "w");
    char block[4096] = {0};
    long total = 0;
    for (int i = 0; i < 50000; i++) {
        if (fwrite(block, 1, sizeof block, f) != sizeof block) break;
        total += sizeof block;
    }
    printf("%d\\n", total < 100L * 1024 * 1024 ? 1 : 0);`, '#include <signal.h>'));
  // Either fwrite fails or the program is stopped (SIGXFSZ); it never gets to 200 MB.
  assert.ok(r.status !== 'SUCCESS' || r.output === '1\n', JSON.stringify(r));
});
