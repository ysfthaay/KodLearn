const express = require('express');
const { FieldValue } = require('firebase-admin/firestore');
const router = express.Router();
const { db } = require('../config/firebase');
const { requireAuth } = require('../middleware/auth');
const { runCode } = require('../services/codeRunner');
const { getFeedback, chat, getHint, lessonKoda } = require('../services/aiTutor');
const { createLimiter } = require('../services/rateLimit');
const { gradeDetails, PASS_THRESHOLD } = require('../services/grader');
const { gradeWithTests, displayInput } = require('../services/testGrader');
const { CHAPTERS, getProblem } = require('../data/problems');
const { computeStreak } = require('../services/streak');
const { buildLeaders } = require('../services/leaderboard');
const { t } = require('../i18n');
const { LESSON_POINTS, lessonExists } = require('../data/lessons');

const POINTS_PER_PROBLEM = 10;

// ── Daily activity helpers ──
// Records per-day engagement on the user doc as a map `dailyActivity.{YYYY-MM-DD} = count`.
// The map is pruned to the last 365 days on each write so the doc never grows
// unbounded. The profile page reads this directly to render a contribution
// heatmap.

function _dateKey(d) {
  const y = d.getFullYear();
  const m = String(d.getMonth() + 1).padStart(2, '0');
  const day = String(d.getDate()).padStart(2, '0');
  return `${y}-${m}-${day}`;
}

async function _recordActivity(userRef, userData, weight = 1) {
  try {
    const todayKey = _dateKey(new Date());
    const cutoff = new Date();
    cutoff.setDate(cutoff.getDate() - 365);
    const cutoffKey = _dateKey(cutoff);

    // Read current map, prune anything older than the cutoff, then increment
    // today's count by `weight`. Rewriting the whole field is fine for a
    // ~366-entry map; it stays well under Firestore's 1 MB doc limit.
    const current = (userData && userData.dailyActivity) || {};
    const pruned = {};
    for (const [k, v] of Object.entries(current)) {
      if (k >= cutoffKey) pruned[k] = v;
    }
    pruned[todayKey] = (pruned[todayKey] || 0) + weight;
    // mergeFields replaces dailyActivity wholesale (so pruning sticks) and
    // still works if the user doc doesn't exist yet.
    await userRef.set({ dailyActivity: pruned }, { mergeFields: ['dailyActivity'] });
  } catch (e) {
    // Never let activity-tracking failures bubble up and break the user's
    // run/login.
    console.error('dailyActivity record failed:', e);
  }
}

// Marks the problem completed and awards points exactly once, even if two
// runs finish at the same moment. Returns true if this call awarded points.
async function _awardCompletion(userRef, problemId) {
  return db.runTransaction(async (tx) => {
    const snap = await tx.get(userRef);
    const completed = (snap.data() || {}).completedProblems || [];
    if (completed.includes(problemId)) return false;
    tx.set(userRef, {
      completedProblems: FieldValue.arrayUnion(problemId),
      totalScore: FieldValue.increment(POINTS_PER_PROBLEM),
    }, { merge: true });
    return true;
  });
}

router.post('/run', requireAuth, async (req, res) => {
  try {
    const { code, problemId, stdin, style, step } = req.body;
    const uid = req.user.uid;
    const lang = req.lang;
    const problem = getProblem(problemId, lang);

    if (typeof code !== 'string' || code.trim() === '') {
      return res.status(400).json({ error: t(lang, 'codeEmpty') });
    }

    let result;
    let accuracy = 0;
    let gradeCheck = null;
    let expectedOutput = problem ? problem.expectedOutput : null;
    let tests = null;
    let testSummary = null;
    let readsInput = null;
    if (problem && Array.isArray(problem.tests) && problem.tests.length > 0) {
      // Graded with the problem's own inputs, not what the learner typed:
      // printf("12") passes one test, not the others.
      const graded = await gradeWithTests(code, problem, lang);
      ({ result, accuracy, gradeCheck, expectedOutput, tests, readsInput } = graded);
      testSummary = graded.summary;
    } else {
      result = await runCode(code, typeof stdin === 'string' ? stdin : '', lang);
      if (result.status === 'SUCCESS' && problem) {
        ({ score: accuracy, check: gradeCheck } = gradeDetails(problem.expectedOutput, result.output || '', lang));
      }
    }
    const feedback = await getFeedback(code, result, problem ? problem.id : null, { style, step, lang, testSummary });

    const userRef = db.collection('users').doc(uid);
    await userRef.collection('sessions').add({
      code,
      problemId: problem ? problem.id : null,
      status: result.status,
      output: result.output,
      error: result.error,
      feedback,
      accuracy,
      timestamp: new Date(),
    });

    const passed = accuracy >= PASS_THRESHOLD;
    const newlyCompleted = passed ? await _awardCompletion(userRef, problem.id) : false;

    // Heatmap input: running code counts as engagement. A completing run
    // weighs more than a failing one so the heatmap reflects effort, not
    // just time on the page.
    const userData = (await userRef.get()).data() || {};
    await _recordActivity(userRef, userData, passed ? 3 : 1);

    // expectedOutput + gradeCheck let the editor show where the output
    // differs and explain the score (Phase 3, docs/accessibility-plan.md).
    res.json({
      result,
      feedback,
      accuracy,
      gradeCheck,
      expectedOutput,
      // Per test: passed or not; input/expected/actual for visible tests only.
      tests,
      readsInput,
      newlyCompleted,
    });

  } catch (error) {
    console.error('Run hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

// The task text and exact expected output, so the editor can show them
// before the learner runs anything. The backend catalog stays the single
// source for expected outputs.
router.get('/problem/:id', requireAuth, (req, res) => {
  const problem = getProblem(req.params.id, req.lang);
  if (!problem) return res.status(404).json({ error: t(req.lang, 'problemNotFound') });
  const { id, title, description, expectedOutput, difficulty, topic } = problem;
  // Test problems: the visible tests as examples, and how many are hidden.
  const tests = Array.isArray(problem.tests) ? problem.tests : null;
  const examples = tests ? tests.filter((x) => !x.hidden).map((x) => ({ input: displayInput(x), output: x.output })) : null;
  const hiddenTests = tests ? tests.filter((x) => x.hidden).length : 0;
  res.json({ id, title, description, expectedOutput, difficulty, topic, examples, hiddenTests });
});

router.get('/level/:uid', requireAuth, async (req, res) => {
  try {
    const { uid } = req.params;
    if (uid !== req.user.uid) {
      return res.status(403).json({ error: t(req.lang, 'forbidden') });
    }

    const userRef = db.collection('users').doc(uid);
    const userData = (await userRef.get()).data() || {};
    const completedProblems = userData.completedProblems || [];
    const done = (id) => completedProblems.includes(id);
    const allDone = (ids) => ids.every(done);

    // ── Per-chapter sequential unlock ──
    // Within a chapter:
    //   Kolay   → always unlocked
    //   Orta    → unlocked once all of THIS chapter's Kolay are done
    //   Zor     → unlocked once all of THIS chapter's Orta are done
    // Chapters are independent of each other.
    const unlockedProblems = [];
    for (const ch of CHAPTERS) {
      unlockedProblems.push(...ch.Kolay);
      if (allDone(ch.Kolay)) {
        unlockedProblems.push(...ch.Orta);
        if (allDone(ch.Orta)) {
          unlockedProblems.push(...ch.Zor);
        }
      }
    }

    // ── Global level label (display only) ──
    const allEasy   = CHAPTERS.flatMap((c) => c.Kolay);
    const allMedium = CHAPTERS.flatMap((c) => c.Orta);

    let level;
    let unlockedDifficulties;
    if (allDone(allMedium)) {
      level = 'advanced';
      unlockedDifficulties = ['Kolay', 'Orta', 'Zor'];
    } else if (allDone(allEasy)) {
      level = 'intermediate';
      unlockedDifficulties = ['Kolay', 'Orta'];
    } else {
      level = 'beginner';
      unlockedDifficulties = ['Kolay'];
    }

    await userRef.set({ level }, { merge: true });
    // `unlockedProblems` is the authoritative gate; the legacy
    // `unlockedDifficulties` is kept for backward-compat.
    res.json({
      level,
      unlockedDifficulties,
      unlockedProblems,
      completedProblems,
    });

  } catch (error) {
    console.error('Level hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

// Marks a lesson finished and awards its points exactly once (lessons plan,
// decision 1). Only lessons that exist count, so a client can't farm points
// with made-up topic ids.
async function _awardLesson(userRef, topicId) {
  return db.runTransaction(async (tx) => {
    const snap = await tx.get(userRef);
    const done = (snap.data() || {}).completedLessons || [];
    if (done.includes(topicId)) return false;
    tx.set(userRef, {
      completedLessons: FieldValue.arrayUnion(topicId),
      totalScore: FieldValue.increment(LESSON_POINTS),
    }, { merge: true });
    return true;
  });
}

router.post('/lesson/complete', requireAuth, async (req, res) => {
  try {
    const { topicId } = req.body || {};
    if (!lessonExists(topicId)) {
      return res.status(404).json({ error: t(req.lang, 'lessonNotFound') });
    }
    const userRef = db.collection('users').doc(req.user.uid);
    const newlyCompleted = await _awardLesson(userRef, topicId);
    if (newlyCompleted) {
      const userData = (await userRef.get()).data() || {};
      await _recordActivity(userRef, userData, 1);
    }
    res.json({ newlyCompleted, points: newlyCompleted ? LESSON_POINTS : 0 });
  } catch (error) {
    console.error('Lesson hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

// Koda inside lessons: explain a card, answer a question about it, or give
// friendly feedback on the learner's own explanation (lessons plan, Phase 4).
const lessonKodaAllowed = createLimiter({ max: 20, windowMs: 10 * 60 * 1000 });

router.post('/lesson/koda', requireAuth, async (req, res) => {
  try {
    const { topicId, style } = req.body || {};
    if (!lessonExists(topicId)) {
      return res.status(404).json({ error: t(req.lang, 'lessonNotFound') });
    }
    if (!lessonKodaAllowed(req.user.uid)) {
      return res.status(429).json({ error: t(req.lang, 'kodaBusy') });
    }
    const response = await lessonKoda(req.body, { style, lang: req.lang });
    res.json({ response });
  } catch (error) {
    console.error('Lesson Koda hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

router.post('/hint', requireAuth, async (req, res) => {
  try {
    const { code, problemId, style, level, previousHints, step } = req.body;
    if (typeof code !== 'string' || code.trim() === '') {
      return res.status(400).json({ error: t(req.lang, 'codeEmpty') });
    }

    const problem = getProblem(problemId, req.lang);
    // `level` (1–3) asks for a progressive hint; without it, the classic
    // single hint. `previousHints` keeps a sequence from repeating itself.
    const result = await getHint(code, problem ? problem.id : null, { style, level, previousHints, step, lang: req.lang });
    // Always returns { success, errorLine, hint, level, hasMore }, even on
    // internal errors.
    res.json(result);
  } catch (error) {
    console.error('Hint hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

router.post('/chat', requireAuth, async (req, res) => {
  try {
    const { message, problemId, chatHistory, style, step } = req.body;

    if (typeof message !== 'string' || message.trim() === '') {
      return res.status(400).json({ error: t(req.lang, 'messageEmpty') });
    }

    const problem = getProblem(problemId, req.lang);
    const response = await chat(
      message,
      problem ? problem.id : null,
      Array.isArray(chatHistory) ? chatHistory : [],
      style,
      step,
      req.lang,
    );
    res.json({ response });

  } catch (error) {
    console.error('Chat hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

router.post('/streak', requireAuth, async (req, res) => {
  try {
    const uid = req.user.uid;
    const userRef = db.collection('users').doc(uid);
    const userDoc = await userRef.get();
    const userData = userDoc.data() || {};

    const now = new Date();
    const toDate = (v) => (v && typeof v.toDate === 'function' ? v.toDate() : null);
    // Rest days come from the learner's saved setting, read here on the
    // server, so a request can't grant itself one.
    const restDaysEnabled = !!(userData.preferences && userData.preferences.restDays === true);

    const r = computeStreak({
      now,
      streak: userData.streak || 0,
      lastLogin: toDate(userData.lastLoginDate),
      restDaysEnabled,
      lastRestDay: toDate(userData.lastRestDay),
      weekStart: toDate(userData.weekStart),
      weekActiveDays: userData.weekActiveDays,
    });

    await userRef.set({
      streak: r.streak,
      lastLoginDate: now,
      weekStart: r.weekStart,
      weekActiveDays: r.weekActiveDays,
      ...(r.restDayUsedNow ? { lastRestDay: r.lastRestDay } : {}),
    }, { merge: true });

    // Logging in counts as activity for the heatmap.
    await _recordActivity(userRef, userData, 1);

    res.json({
      streak: r.streak,
      lastLoginDate: now.getTime(),
      weekActiveDays: r.weekActiveDays,
      weekStart: r.weekStart.getTime(),
      // Weekday index (0 = Mon) of this week's rest day, if any, and whether
      // one was used just now (the dashboard mentions it once).
      restDayIndex: r.restDayIndex,
      restDayUsed: r.restDayUsedNow,
    });

  } catch (error) {
    console.error('Streak hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

router.get('/leaderboard', async (req, res) => {
  try {
    const limit = Math.min(parseInt(req.query.limit, 10) || 10, 50);

    // Over-fetch so the list stays full after leaving out learners who
    // chose "Beni sıralamada gösterme".
    const snapshot = await db.collection('users')
      .orderBy('totalScore', 'desc')
      .limit(Math.min(limit * 3 + 10, 200))
      .get();

    const leaders = buildLeaders(snapshot.docs.map((doc) => ({ id: doc.id, data: doc.data() })), limit);

    res.json({ leaders });
  } catch (error) {
    console.error('Leaderboard hatası:', error);
    res.status(500).json({ error: t(req.lang, 'serverError') });
  }
});

module.exports = router;
