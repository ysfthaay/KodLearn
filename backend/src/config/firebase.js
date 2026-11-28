const admin = require('firebase-admin');

// The service account comes from FIREBASE_SERVICE_ACCOUNT (its JSON, as in
// the Docker image, where secrets are environment variables) or, locally,
// from backend/firebase-key.json.
const serviceAccount = process.env.FIREBASE_SERVICE_ACCOUNT
  ? JSON.parse(process.env.FIREBASE_SERVICE_ACCOUNT)
  : require('../../firebase-key.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

const db = admin.firestore();

module.exports = { admin, db };
