// Classroom mode (docs/next-steps-plan.md, Phase 7): /api/code/classes.
// Errors come back as { code } (badCode, notTeacher, …) for the app to put
// into words in its own language.
const express = require('express');
const { db } = require('../config/firebase');
const { requireAuth } = require('../middleware/auth');
const { createLimiter } = require('../services/rateLimit');
const classes = require('../services/classes');

const router = express.Router();
router.use(requireAuth);

// Join codes are short; slow down guessing.
const joinAllowed = createLimiter({ max: 10, windowMs: 10 * 60 * 1000 });
const writeAllowed = createLimiter({ max: 60, windowMs: 10 * 60 * 1000 });

function handle(fn) {
  return async (req, res) => {
    try {
      const out = await fn(req, res);
      if (!res.headersSent) res.json(out ?? { ok: true });
    } catch (e) {
      if (e instanceof classes.ClassError) return res.status(e.status).json({ code: e.code });
      console.error('Sınıf hatası:', e);
      res.status(500).json({ code: 'serverError' });
    }
  };
}

function limited(allowed, fn) {
  return handle(async (req, res) => {
    if (!allowed(req.user.uid)) throw new classes.ClassError('tooMany', 429);
    return fn(req, res);
  });
}

router.get('/', handle((req) => classes.myClasses(db, req.user.uid)));
router.post('/', limited(writeAllowed, (req) => classes.createClass(db, req.user.uid, (req.body || {}).name)));
router.post('/join', limited(joinAllowed, (req) => classes.joinClass(db, req.user.uid, (req.body || {}).code)));
router.post('/:id/leave', limited(writeAllowed, (req) => classes.leaveClass(db, req.user.uid, req.params.id)));
router.get('/:id', handle((req) => classes.classReport(db, req.user.uid, req.params.id)));
router.put('/:id/assignments', limited(writeAllowed, async (req) => ({ assignments: await classes.setAssignments(db, req.user.uid, req.params.id, (req.body || {}).assignments) })));
router.put('/:id/name', limited(writeAllowed, (req) => classes.renameClass(db, req.user.uid, req.params.id, (req.body || {}).name)));
router.delete('/:id/members/:uid', limited(writeAllowed, (req) => classes.removeMember(db, req.user.uid, req.params.id, req.params.uid)));
router.delete('/:id', limited(writeAllowed, (req) => classes.deleteClass(db, req.user.uid, req.params.id)));

module.exports = router;
