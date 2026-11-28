// Every saved practice variation (content/practice/, Phase 4) still passes
// the gcc check, so a hand edit can't sneak in a wrong answer.
const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { runCode } = require('../src/services/codeRunner');
const { checkVariation } = require('../src/services/practiceCheck');

const root = path.join(__dirname, '..', '..', 'content', 'practice');
const variations = [];
for (const lang of fs.existsSync(root) ? fs.readdirSync(root) : []) {
  for (const file of fs.readdirSync(path.join(root, lang)).filter((f) => f.endsWith('.json'))) {
    const data = JSON.parse(fs.readFileSync(path.join(root, lang, file), 'utf8'));
    for (const [key, list] of Object.entries(data.blocks || {})) {
      list.forEach((v, i) => variations.push({ where: `${lang} ${data.topicId} ${key} #${i + 1}`, v }));
    }
  }
}

for (const { where, v } of variations) {
  test(`practice still checks out: ${where} (${v.type})`, async () => {
    assert.deepEqual(await checkVariation(v, runCode), []);
  });
}
