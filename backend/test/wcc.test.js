// C in the browser (docs/next-steps-plan.md, Phase 5): the in-browser
// compiler (frontend/web/wcc) must print exactly what gcc prints for every
// lesson and practice program it would run. Programs it hands to the
// server (prefersServer: sizeof, long, goto) are left out.
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');

const WEB = path.join(__dirname, '..', '..', 'frontend', 'web', 'wcc');
const CONTENT = path.join(__dirname, '..', '..', 'content');
const INPUT = '7\n3\n2.5\nKodLearn\n';
const norm = (s) => String(s || '').replace(/\r/g, '').split('\n').map((l) => l.trimEnd()).join('\n').trimEnd();

let core;
let cc;
test.before(async () => {
  core = await import(path.join(WEB, 'wcc-core.js'));
  cc = core.createCompiler(fs.readFileSync(path.join(WEB, 'cc.wasm')), JSON.parse(fs.readFileSync(path.join(WEB, 'sysroot.json'), 'utf8')));
});

const programs = [];
for (const lang of ['tr', 'en', 'de']) {
  const dir = path.join(CONTENT, 'lessons', lang);
  for (const f of fs.readdirSync(dir)) {
    const { topics } = JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8'));
    for (const [id, l] of Object.entries(topics)) l.cards.forEach((card, c) => card.blocks.forEach((b, i) => {
      const where = `${lang} ${id} card ${c + 1} block ${i + 1} (${b.type})`;
      if (['code', 'runnable', 'challenge', 'predict', 'trace'].includes(b.type)) programs.push({ where, code: b.code });
      if (b.type === 'fillGap') programs.push({ where, code: b.answers.reduce((s, a) => s.replace('___', a[0]), b.code) });
      if (b.type === 'parsons') programs.push({ where, code: b.lines.join('\n') });
    }));
  }
}
const practiceDir = path.join(CONTENT, 'practice');
for (const lang of fs.existsSync(practiceDir) ? fs.readdirSync(practiceDir) : []) {
  for (const f of fs.readdirSync(path.join(practiceDir, lang))) {
    const d = JSON.parse(fs.readFileSync(path.join(practiceDir, lang, f), 'utf8'));
    for (const [k, vs] of Object.entries(d.blocks)) vs.forEach((v, i) => {
      if (v.type === 'predict') programs.push({ where: `practice ${lang} ${d.topicId} ${k} #${i + 1}`, code: v.code });
    });
  }
}

test('the browser compiler runs most lesson programs itself', async () => {
  const mine = programs.filter((p) => !core.prefersServer(p.code));
  assert.ok(mine.length > programs.length * 0.75, `${mine.length} of ${programs.length}`);
});

for (const p of programs) {
  test(`same as gcc: ${p.where}`, async (t) => {
    if (core.prefersServer(p.code)) return t.skip('runs on the server');
    const c = cc.compile(p.code);
    assert.ok(c.ok, c.errors);
    const r = cc.run(c.module, { input: INPUT, eof: true });
    const ref = await runCode(p.code, INPUT);
    assert.equal(ref.status, 'SUCCESS');
    // %p prints addresses, which differ on every run anyway.
    const strip = (s) => norm(s).replace(/0x[0-9a-f]+/gi, '0x…');
    assert.equal(strip(r.stdout), strip(ref.output));
  });
}

test('a prompt shows before the program waits, and replay continues it', () => {
  const c = cc.compile('#include <stdio.h>\nint main() {\n    int n = 0;\n    printf("Sayi: ");\n    scanf("%d", &n);\n    printf("iki kati %d\\n", n * 2);\n    return 0;\n}');
  assert.ok(c.ok, c.errors);
  const first = cc.run(c.module, { input: '' });
  assert.deepEqual([first.status, first.stdout], ['needsInput', 'Sayi: ']);
  const second = cc.run(c.module, { input: '21\n' });
  assert.deepEqual([second.status, second.stdout], ['done', 'Sayi: iki kati 42\n']);
});

test('files: the seed file is there, and a program can write and read back its own', () => {
  const c = cc.compile('#include <stdio.h>\nint main() {\n    char s[20];\n    FILE *f = fopen("veri.txt", "r");\n    fgets(s, 20, f);\n    fclose(f);\n    f = fopen("yeni.txt", "w");\n    fprintf(f, "%s", s);\n    fclose(f);\n    f = fopen("yeni.txt", "r");\n    fgets(s, 20, f);\n    printf("%s", s);\n    return 0;\n}');
  assert.ok(c.ok, c.errors);
  assert.equal(cc.run(c.module).stdout, 'KodLearn\n');
});

test('endless output stops; a compile error comes back as text', () => {
  const loop = cc.compile('#include <stdio.h>\nint main() {\n    while (1) printf("x");\n}');
  assert.equal(cc.run(loop.module, { maxOutput: 1000 }).status, 'tooMuchOutput');
  const bad = cc.compile('int main() { int x = 5 return 0; }');
  assert.equal(bad.ok, false);
  assert.match(bad.errors, /expected/);
});

test('sizeof, long and goto go to the server', () => {
  assert.ok(core.prefersServer('int main() { return sizeof(int *); }'));
  assert.ok(core.prefersServer('long x;'));
  assert.ok(core.prefersServer('goto basa;'));
  assert.ok(core.prefersServer('int main() { printf("long ago"); }'), 'cautious: even inside strings');
  assert.ok(!core.prefersServer('int main() { printf("hi"); }'));
});
