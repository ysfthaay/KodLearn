const express = require('express');
const { FieldValue } = require('firebase-admin/firestore');
const router = express.Router();
const { db } = require('../config/firebase');
const { requireAuth } = require('../middleware/auth');
const { runCode } = require('../services/codeRunner');
const { getFeedback, chat, getHint } = require('../services/aiTutor');
const { gradeDetails, PASS_THRESHOLD } = require('../services/grader');
const { CHAPTERS, getProblem } = require('../data/problems');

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
    const { code, problemId, stdin, style } = req.body;
    const uid = req.user.uid;
    const problem = getProblem(problemId);

    if (typeof code !== 'string' || code.trim() === '') {
      return res.status(400).json({ error: 'Kod boş olamaz' });
    }

    const result = await runCode(code, typeof stdin === 'string' ? stdin : '');
    const feedback = await getFeedback(code, result, problem ? problem.id : null, { style });

    let accuracy = 0;
    let gradeCheck = null;
    if (result.status === 'SUCCESS' && problem) {
      ({ score: accuracy, check: gradeCheck } = gradeDetails(problem.expectedOutput, result.output || ''));
    }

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
      expectedOutput: problem ? problem.expectedOutput : null,
      newlyCompleted,
    });

  } catch (error) {
    console.error('Run hatası:', error);
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

// The task text and exact expected output, so the editor can show them
// before the learner runs anything. The backend catalog stays the single
// source for expected outputs.
router.get('/problem/:id', requireAuth, (req, res) => {
  const problem = getProblem(req.params.id);
  if (!problem) return res.status(404).json({ error: 'Problem bulunamadı' });
  const { id, title, description, expectedOutput, difficulty, topic } = problem;
  res.json({ id, title, description, expectedOutput, difficulty, topic });
});

router.get('/level/:uid', requireAuth, async (req, res) => {
  try {
    const { uid } = req.params;
    if (uid !== req.user.uid) {
      return res.status(403).json({ error: 'Yetkisiz' });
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
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

router.post('/hint', requireAuth, async (req, res) => {
  try {
    const { code, problemId, style, level, previousHints } = req.body;
    if (typeof code !== 'string' || code.trim() === '') {
      return res.status(400).json({ error: 'Kod boş olamaz' });
    }

    const problem = getProblem(problemId);
    // `level` (1–3) asks for a progressive hint; without it, the classic
    // single hint. `previousHints` keeps a sequence from repeating itself.
    const result = await getHint(code, problem ? problem.id : null, { style, level, previousHints });
    // Always returns { success, errorLine, hint, level, hasMore }, even on
    // internal errors.
    res.json(result);
  } catch (error) {
    console.error('Hint hatası:', error);
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

router.post('/chat', requireAuth, async (req, res) => {
  try {
    const { message, problemId, chatHistory, style } = req.body;

    if (typeof message !== 'string' || message.trim() === '') {
      return res.status(400).json({ error: 'Mesaj boş olamaz' });
    }

    const problem = getProblem(problemId);
    const response = await chat(
      message,
      problem ? problem.id : null,
      Array.isArray(chatHistory) ? chatHistory : [],
      style,
    );
    res.json({ response });

  } catch (error) {
    console.error('Chat hatası:', error);
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

router.post('/streak', requireAuth, async (req, res) => {
  try {
    const uid = req.user.uid;
    const userRef = db.collection('users').doc(uid);
    const userDoc = await userRef.get();
    const userData = userDoc.data() || {};

    const now = new Date();
    const today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
    const lastLogin = userData.lastLoginDate ? userData.lastLoginDate.toDate() : null;

    // ── Total streak (multi-week, only resets if a calendar day is missed) ──
    let streak = userData.streak || 0;
    if (lastLogin) {
      const lastLoginDay = new Date(lastLogin.getFullYear(), lastLogin.getMonth(), lastLogin.getDate());
      const diffDays = Math.round((today - lastLoginDay) / (1000 * 60 * 60 * 24));
      if (diffDays === 0) {
        // Same day, no change.
      } else if (diffDays === 1) {
        streak += 1;
      } else {
        streak = 1;
      }
    } else {
      streak = 1;
    }

    // ── Weekly active-days tracking ──
    // JS Date.getDay() is 0=Sun…6=Sat. Convert to ISO-style 0=Mon…6=Sun so
    // the array indices line up with the UI's "P S Ç P C C P" row, which
    // reads left-to-right starting with Monday.
    const jsDow = today.getDay();
    const todayMondayIdx = jsDow === 0 ? 6 : jsDow - 1;
    const thisMonday = new Date(today);
    thisMonday.setDate(today.getDate() - todayMondayIdx);

    // weekActiveDays is rebuilt each call from two sources:
    //   1) Backfill from streak: `streak === N` means today plus the
    //      previous N-1 days were active. Mark those on or after Monday.
    //   2) The stored array, only if it belongs to the current week. This
    //      keeps days that aren't part of the current streak.
    // Crossing into a new Monday resets naturally: storedWeekStart won't
    // match thisMonday, so nothing from last week gets merged in.
    const activeDaysSet = new Set();

    const daysToBackfill = Math.min(streak, todayMondayIdx + 1);
    for (let i = 0; i < daysToBackfill; i++) {
      activeDaysSet.add(todayMondayIdx - i);
    }

    const storedWeekStart = userData.weekStart ? userData.weekStart.toDate() : null;
    if (storedWeekStart &&
        storedWeekStart.getTime() === thisMonday.getTime() &&
        Array.isArray(userData.weekActiveDays)) {
      for (const d of userData.weekActiveDays) {
        if (typeof d === 'number' && d >= 0 && d <= 6) {
          activeDaysSet.add(d);
        }
      }
    }

    const weekActiveDays = [...activeDaysSet].sort((a, b) => a - b);

    await userRef.set({
      streak,
      lastLoginDate: now,
      weekStart: thisMonday,
      weekActiveDays,
    }, { merge: true });

    // Logging in counts as activity for the heatmap.
    await _recordActivity(userRef, userData, 1);

    res.json({
      streak,
      lastLoginDate: now.getTime(),
      weekActiveDays,
      weekStart: thisMonday.getTime(),
    });

  } catch (error) {
    console.error('Streak hatası:', error);
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

router.get('/leaderboard', async (req, res) => {
  try {
    const limit = Math.min(parseInt(req.query.limit, 10) || 10, 50);

    const snapshot = await db.collection('users')
      .orderBy('totalScore', 'desc')
      .limit(limit)
      .get();

    const leaders = snapshot.docs.map((doc, idx) => {
      const data = doc.data() || {};
      const fullName = `${data.name || ''} ${data.surname || ''}`.trim();
      const fallback = (data.email || 'Anon').split('@')[0];
      return {
        uid: doc.id,
        rank: idx + 1,
        name: fullName.length > 0 ? fullName : fallback,
        score: data.totalScore || 0,
      };
    });

    res.json({ leaders });
  } catch (error) {
    console.error('Leaderboard hatası:', error);
    res.status(500).json({ error: 'Sunucu hatası' });
  }
});

module.exports = router;
