// Generates verified practice for one lesson (docs/next-steps-plan.md, Phase 4):
//   cd backend && node scripts/generate-practice.js ch2-t2 [--lang tr] [--ask 8] [--keep 4]
//   cd backend && node scripts/generate-practice.js --all [--lang tr]   # exercises without practice yet
//   add --verbose to see why variations were dropped
//   cd backend && node scripts/generate-practice.js --recheck [--lang tr]  # saved practice against today's rules (no Gemini)
// Gemini's per-minute limit and "busy" answers (503) are waited out and
// retried; it stops only when the daily quota is used up, and a rerun with
// --all goes on where it stopped (also filling exercises a failed call left
// out). The AI tutor (Koda) shares that quota.
// Gemini drafts variations of the lesson's predict, fill-the-gap and
// spot-the-bug exercises; each is compiled and run in the sandbox, and only
// the ones gcc confirms are saved to content/practice/<lang>/<topic>.json.
// Then: node content/generate.mjs, and review docs/translations/practice-<lang>.md.
require('dotenv').config({ path: require('path').join(__dirname, '..', '.env') });
const fs = require('fs');
const path = require('path');
const { genAI, TEXT_MODEL } = require('../src/services/aiTutor');
const { runCode } = require('../src/services/codeRunner');
const { TYPES, norm, checkVariation, widenAnswers } = require('../src/services/practiceCheck');
const { SchemaType } = require('@google/generative-ai');
const { practicePrompt, practiceSchema, toBlock, typed, classifyGeminiError } = require('../src/services/practicePrompt');

const arg = (name, fallback) => {
  const i = process.argv.indexOf(`--${name}`);
  return i > 0 ? process.argv[i + 1] : fallback;
};
const topicId = process.argv[2];
const lang = arg('lang', 'tr');
const ask = Number(arg('ask', 8));
const keep = Number(arg('keep', 4));
const verbose = process.argv.includes('--verbose');
const root = path.join(__dirname, '..', '..', 'content');
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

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
    generationConfig: { responseMimeType: 'application/json', responseSchema: practiceSchema(block.type, SchemaType, { typedAnswer: typed(block) }), temperature: 0.9 },
  });
  // Invalid JSON gets one more try; Gemini's per-minute limit and "busy"
  // answers are waited out (up to 6 times); the daily quota stops the run.
  let badJson = 0;
  for (let attempt = 0; ; attempt++) {
    try {
      const res = await model.generateContent(practicePrompt(card, block, lang, ask));
      limitedInARow = 0;
      const parsed = JSON.parse(res.response.text());
      return Array.isArray(parsed) ? parsed.map((item) => toBlock(block.type, item)) : [];
    } catch (e) {
      if (e instanceof SyntaxError) {
        if (++badJson > 1) throw e;
        continue;
      }
      const c = classifyGeminiError(e.message || String(e));
      if (c.kind === 'daily') throw new QuotaError(e.message);
      if (c.kind === 'wait') {
        if (!shownLimit) {
          shownLimit = true;
          console.log(`  Gemini 429: ${String(e.message).replace(/\s+/g, ' ').slice(0, 400)}`);
        }
        // Still limited after waiting several times: the day's quota is gone.
        if (++limitedInARow > 4) throw new QuotaError(e.message);
      }
      // Still no connection after ~5 minutes: stop rather than fail every lesson left.
      if (c.kind === 'offline' && attempt >= 5) throw new OfflineError(e.message);
      if (c.kind === 'other' || attempt >= 5) throw e;
      const wait = c.waitMs ?? 15000 * (attempt + 1);
      console.log(`  Gemini ${{ wait: 'per-minute limit', busy: 'busy', offline: 'unreachable (no connection)' }[c.kind]}; waiting ${Math.round(wait / 1000)} s…`);
      await sleep(wait);
    }
  }
}

/** The lesson's exercises (`card_block` keys) that practice is made for. */
function exerciseKeys(lesson) {
  return lesson.cards.flatMap((card, c) => card.blocks.flatMap((block, b) => (TYPES.includes(block.type) ? [`${c}_${b}`] : [])));
}

const practiceFile = (t) => path.join(root, 'practice', lang, `${t}.json`);
const savedPractice = (t) => (fs.existsSync(practiceFile(t)) ? JSON.parse(fs.readFileSync(practiceFile(t), 'utf8')) : null);

/** Exercises with no practice yet that Gemini hasn't already been asked for. */
function missingKeys(t) {
  const saved = savedPractice(t);
  const lesson = lessonOf(t);
  if (!lesson) return [];
  const has = new Set([...Object.keys(saved?.blocks || {}), ...(saved?.noneKept || [])]);
  return exerciseKeys(lesson).filter((k) => !has.has(k));
}

class QuotaError extends Error {}
/** The connection to Gemini is gone; stops the run like the quota does. */
class OfflineError extends QuotaError {}
const stopReason = (e) => (e instanceof OfflineError ? "Gemini can't be reached (no connection)" : "Gemini's daily quota is used up");
let limitedInARow = 0;
let shownLimit = false;

function allTopics() {
  const dir = path.join(root, 'lessons', lang);
  return fs.readdirSync(dir).sort().flatMap((f) => Object.keys(JSON.parse(fs.readFileSync(path.join(dir, f), 'utf8')).topics));
}

/** Checks saved practice against the current rules: drops what fails, widens answers. */
async function recheck() {
  const dir = path.join(root, 'practice', lang);
  for (const f of fs.readdirSync(dir).sort()) {
    const t = f.replace(/\.json$/, '');
    const saved = savedPractice(t);
    const lesson = lessonOf(t);
    let dropped = 0;
    let widened = 0;
    for (const [key, list] of Object.entries(saved.blocks)) {
      const [c, b] = key.split('_').map(Number);
      const seen = [norm(lesson.cards[c].blocks[b].code)];
      const keepList = [];
      for (const v of list) {
        const problems = await checkVariation(v, runCode, seen);
        if (problems.length) {
          dropped++;
          if (verbose) console.log(`  ${t} ${key} dropped: ${problems.join('; ')}`);
          continue;
        }
        seen.push(norm(v.code));
        const w = await widenAnswers(v, runCode);
        if (JSON.stringify(w.answers) !== JSON.stringify(v.answers)) widened++;
        keepList.push(w);
      }
      if (keepList.length) saved.blocks[key] = keepList;
      else {
        delete saved.blocks[key];
        // Nothing left: ask Gemini again on the next --all.
      }
    }
    fs.writeFileSync(practiceFile(t), JSON.stringify(saved, null, 2) + '\n');
    console.log(`${t}: ${dropped} dropped, ${widened} with more accepted answers`);
  }
}

(async () => {
  if (topicId === '--recheck') {
    await recheck();
    process.exit(0);
  }
  if (topicId === '--all') {
    const todo = allTopics().filter((t) => missingKeys(t).length);
    console.log(`${todo.length} ${lang} lessons with exercises still to do.`);
    for (const t of todo) {
      console.log(`\n##### ${t}`);
      try {
        await generate(t);
      } catch (e) {
        if (e instanceof QuotaError) {
          console.log(`\nStopped: ${stopReason(e)}. Run again ${e instanceof OfflineError ? 'once it is back' : 'tomorrow'} with --all to go on from ${t}.`);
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
      console.log(`Stopped: ${stopReason(e)}. Try again ${e instanceof OfflineError ? 'once it is back' : 'tomorrow'}.`);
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
  const saved = savedPractice(topicId);
  const out = {
    topicId,
    lang,
    generatedBy: TEXT_MODEL,
    date: new Date().toISOString().slice(0, 10),
    blocks: { ...(saved?.blocks || {}) },
    noneKept: [...(saved?.noneKept || [])],
  };
  const todo = new Set(missingKeys(topicId));
  const reasons = {};
  let proposed = 0;
  let kept = 0;

  for (const [c, card] of lesson.cards.entries()) {
    for (const [b, block] of card.blocks.entries()) {
      if (!TYPES.includes(block.type) || !todo.has(`${c}_${b}`)) continue;
      const where = `card ${c + 1} block ${b + 1} (${block.type})`;
      let drafts = [];
      try {
        drafts = await draft(card, block);
      } catch (e) {
        if (e instanceof QuotaError) {
          save(topicId, out);
          throw e;
        }
        console.log(`${where}: Gemini failed: ${String(e.message).split('\n')[0].slice(0, 200)}`);
        continue;
      }
      const seen = [norm(block.code)];
      const good = [];
      for (const v of drafts) {
        proposed++;
        const problems = await checkVariation(v, runCode, seen);
        if (problems.length) {
          const key = problems[0].replace(/ \(.*\)$/, '').replace(/".*?"/g, '…');
          reasons[key] = (reasons[key] || 0) + 1;
          if (verbose) {
            const fix = v.type === 'spotBug' ? `\n    bug line ${v.bugLine}, fix${v.fixLine ? ` for line ${v.fixLine}` : ''}: ${JSON.stringify(v.fix)}` : '';
            console.log(`  dropped: ${problems.join('; ')}\n${v.code.split('\n').map((l) => `    | ${l}`).join('\n')}${fix}`);
          }
          continue;
        }
        seen.push(norm(v.code));
        good.push(await widenAnswers(v, runCode));
        if (good.length >= keep) break;
      }
      kept += good.length;
      console.log(`${where}: ${good.length} kept of ${drafts.length}`);
      if (good.length) out.blocks[`${c}_${b}`] = good;
      // Gemini answered but nothing passed: don't ask again for this one.
      else if (drafts.length && !out.noneKept.includes(`${c}_${b}`)) out.noneKept.push(`${c}_${b}`);
    }
  }

  console.log(`${kept} kept of ${proposed} checked. Dropped: ${JSON.stringify(reasons)}`);
  save(topicId, out);
}

function save(topicId, out) {
  if (!Object.keys(out.blocks).length && !out.noneKept.length) return; // nothing yet; --all tries again
  const before = savedPractice(topicId);
  // Nothing new (stopped before any answer): leave the file and its date alone.
  if (before && JSON.stringify(before.blocks) === JSON.stringify(out.blocks) && JSON.stringify(before.noneKept || []) === JSON.stringify(out.noneKept)) return;
  if (!out.noneKept.length) delete out.noneKept;
  fs.mkdirSync(path.dirname(practiceFile(topicId)), { recursive: true });
  fs.writeFileSync(practiceFile(topicId), JSON.stringify(out, null, 2) + '\n');
  console.log(`Saved content/practice/${lang}/${topicId}.json. Next: node content/generate.mjs`);
}
