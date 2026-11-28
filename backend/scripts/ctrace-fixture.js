// Trace your own code (docs/next-steps-plan.md, Phase 6): writes every
// lesson program with gcc's output to frontend/test/fixtures/ctrace_gcc.json,
// so the app's tests can check the tracer prints exactly what gcc prints.
// Run it again after changing lesson code:
//   node scripts/ctrace-fixture.js
const fs = require('node:fs');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');

const ROOT = path.join(__dirname, '..', '..');
const OUT = path.join(ROOT, 'frontend', 'test', 'fixtures', 'ctrace_gcc.json');
// The same input the browser-compiler test uses.
const INPUT = '7\n3\n2.5\nKodLearn\n';

function lessonPrograms() {
  const codes = [];
  for (const lang of ['tr', 'en', 'de']) {
    const dir = path.join(ROOT, 'content', 'lessons', lang);
    for (const f of fs.readdirSync(dir).sort()) {
      const { topics } = JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8'));
      for (const l of Object.values(topics)) for (const card of l.cards) for (const b of card.blocks) {
        if (['code', 'runnable', 'challenge', 'predict', 'trace'].includes(b.type)) codes.push(b.code);
        if (b.type === 'fillGap') codes.push(b.answers.reduce((s, a) => s.replace('___', a[0]), b.code));
        if (b.type === 'parsons') codes.push(b.lines.join('\n'));
      }
    }
  }
  return [...new Set(codes)];
}

(async () => {
  const programs = [];
  for (const code of lessonPrograms()) {
    const r = await runCode(code, INPUT);
    if (r.status !== 'SUCCESS') throw new Error(`gcc couldn't run a lesson program (${r.status}):\n${code}`);
    programs.push({ code, output: r.output ?? '' });
  }
  fs.writeFileSync(OUT, `${JSON.stringify({ input: INPUT, programs }, null, 1)}\n`);
  console.log(`${programs.length} programs → ${path.relative(ROOT, OUT)}`);
})();
