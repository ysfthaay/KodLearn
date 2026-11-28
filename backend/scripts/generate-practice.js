// Generates verified practice for one lesson (docs/next-steps-plan.md, Phase 4):
//   cd backend && node scripts/generate-practice.js ch2-t2 [--lang tr] [--ask 8] [--keep 4]
//   cd backend && node scripts/generate-practice.js --all [--lang tr]   # lessons without practice yet
// It stops at Gemini's first quota error (429), so a rerun with --all goes on
// where it stopped; the AI tutor (Koda) shares that quota.
// Gemini drafts variations of the lesson's predict, fill-the-gap and
// spot-the-bug exercises; each is compiled and run in the sandbox, and only
// the ones gcc confirms are saved to content/practice/<lang>/<topic>.json.
// Then: node content/generate.mjs, and review docs/translations/practice-<lang>.md.
require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const fs = require('fs');
const path = require('path');
const { genAI, TEXT_MODEL } = require('../src/services/aiTutor');
const { runCode } = require('../src/services/codeRunner');
const { TYPES, norm, checkVariation } = require('../src/services/practiceCheck');
const { SchemaType } = require('@google/generative-ai');
const { practicePrompt, practiceSchema, toBlock } = require('../src/services/practicePrompt');

const arg = (name, fallback) => {
  const i = process.argv.indexOf(`--${name}`);
  return i > 0 ? process.argv[i + 1] : fallback;
};
const topicId = process.argv[2];
const lang = arg('lang', 'tr');
const ask = Number(arg('ask', 8));
const keep = Number(arg('keep', 4));
const root = path.join(__dirname, '..', '..', 'content');

function lessonOf(id) {
  const dir = path.join(root, 'lessons', lang);
  for (const f of fs.readdirSync(dir)) {
    const { topics } = JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8'));
    if (topics[id]) return topics[id];
  }
  return null;
}

async function draft(card, block) {
  const model = genAI().getGenerativeModel({
    model: TEXT_MODEL,
    generationConfig: { responseMimeType: 'application/json', responseSchema: practiceSchema(block.type, SchemaType), temperature: 0.9 },
  });
  let lastError;
  for (let attempt = 0; attempt < 2; attempt++) {
    try {
      const res = await model.generateContent(practicePrompt(card, block, lang, ask));
      const parsed = JSON.parse(res.response.text());
      return Array.isArray(parsed) ? parsed.map((item) => toBlock(block.type, item)) : [];
    } catch (e) {
      lastError = e;
    }
  }
  throw lastError;
}

class QuotaError extends Error {}

function allTopics() {
  const dir = path.join(root, 'lessons', lang);
  return fs.readdirSync(dir).sort().flatMap((f) => Object.keys(JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8')).topics));
}

(async () => {
  if (topicId === '--all') {
    const done = new Set(fs.existsSync(path.join(root, 'practice', lang)) ? fs.readdirSync(path.join(root, 'practice', lang)).map((f) => f.replace(/\.json$/, '')) : []);
    const todo = allTopics().filter((t) => !done.has(t));
    console.log(`${todo.length} ${lang} lessons without practice.`);
    for (const t of todo) {
      console.log(`\n##### ${t}`);
      try {
        await generate(t);
      } catch (e) {
        if (e instanceof QuotaError) {
          console.log(`\nStopped: Gemini's quota is used up (429). Run again later with --all to go on from ${t}.`);
          process.exit(2);
        }
        throw e;
      }
    }
    process.exit(0);
  }
  try {
    await generate(topicId);
  } catch (e) {
    if (e instanceof QuotaError) {
      console.log("Stopped: Gemini's quota is used up (429). Try again later.");
      process.exit(2);
    }
    throw e;
  }
  process.exit(0);
})().catch((e) => {
  console.error(e.message || e);
  process.exit(1);
});

async function generate(topicId) {
  const lesson = topicId && lessonOf(topicId);
  if (!lesson) throw new Error(`No ${lang} lesson ${topicId}. Usage: node scripts/generate-practice.js <topicId>|--all [--lang tr]`);
  const out = { topicId, lang, generatedBy: TEXT_MODEL, date: new Date().toISOString().slice(0, 10), blocks: {} };
  const reasons = {};
  let proposed = 0;
  let kept = 0;

  for (const [c, card] of lesson.cards.entries()) {
    for (const [b, block] of card.blocks.entries()) {
      if (!TYPES.includes(block.type)) continue;
      const where = `card ${c + 1} block ${b + 1} (${block.type})`;
      let drafts = [];
      try {
        drafts = await draft(card, block);
      } catch (e) {
        if (/\b429\b|quota/i.test(e.message)) throw new QuotaError(e.message);
        console.log(`${where}: Gemini failed: ${e.message}`);
        continue;
      }
      const seen = [norm(block.code)];
      const good = [];
      for (const v of drafts) {
        proposed++;
        const problems = await checkVariation(v, runCode, seen);
        if (problems.length) {
          const key = problems[0].replace(/\(real: .*\)/, '').replace(/".*?"/g, '…');
          reasons[key] = (reasons[key] || 0) + 1;
          continue;
        }
        seen.push(norm(v.code));
        good.push(v);
        if (good.length >= keep) break;
      }
      kept += good.length;
      console.log(`${where}: ${good.length} kept of ${drafts.length}`);
      if (good.length) out.blocks[`${c}_${b}`] = good;
    }
  }

  console.log(`${kept} kept of ${proposed} checked. Dropped: ${JSON.stringify(reasons)}`);
  if (!kept) return; // nothing to save; --all will try this lesson again
  const dir = path.join(root, 'practice', lang);
  fs.mkdirSync(dir, { recursive: true });
  fs.writeFileSync(path.join(dir, `${topicId}.json`), JSON.stringify(out, null, 2) + '\n');
  console.log(`Saved content/practice/${lang}/${topicId}.json. Next: node content/generate.mjs`);
}
