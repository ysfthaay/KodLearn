const { admin } = require('../config/firebase');
const { t, pickLanguage } = require('../i18n');

/**
 * Verifies the Firebase ID token in `Authorization: Bearer <token>` and puts
 * the decoded token on `req.user`. The uid always comes from the token, never
 * from the request body, so a client can't act as another user.
 *
 * Unverified email addresses are rejected, matching the frontend router,
 * which keeps unverified users on the login page.
 */
async function requireAuth(req, res, next) {
  const lang = req.lang || pickLanguage(req.get('Accept-Language'));
  const match = /^Bearer (.+)$/.exec(req.get('Authorization') || '');
  if (!match) {
    return res.status(401).json({ error: t(lang, 'sessionRequired') });
  }
  try {
    const decoded = await admin.auth().verifyIdToken(match[1]);
    if (!decoded.email_verified) {
      return res.status(403).json({ error: t(lang, 'emailNotVerified') });
    }
    req.user = decoded;
    next();
  } catch (_) {
    res.status(401).json({ error: t(lang, 'sessionInvalid') });
  }
}

/**
 * Same check as requireAuth for callers that aren't Express routes (the
 * WebSocket runner). Returns the decoded token, or null if it's missing,
 * invalid, expired or belongs to an unverified email address.
 */
async function verifyToken(token) {
  if (typeof token !== 'string' || token === '') return null;
  try {
    const decoded = await admin.auth().verifyIdToken(token);
    return decoded.email_verified ? decoded : null;
  } catch (_) {
    return null;
  }
}

module.exports = { requireAuth, verifyToken };
