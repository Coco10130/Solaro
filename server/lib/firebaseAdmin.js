const { cert, getApps, initializeApp } = require("firebase-admin/app");
const { getMessaging } = require("firebase-admin/messaging");
const fs = require("fs");

const parseServiceAccount = () => {
  const rawServiceAccount =
    process.env.FIREBASE_SERVICE_ACCOUNT ||
    process.env.FIREBASE_SERVICE_ACCOUNT_BASE64;
  const serviceAccountPath =
    process.env.FIREBASE_SERVICE_ACCOUNT_PATH ||
    (rawServiceAccount && fs.existsSync(rawServiceAccount)
      ? rawServiceAccount
      : null);

  if (!rawServiceAccount && !serviceAccountPath) return null;

  let serviceAccount;

  try {
    if (serviceAccountPath) {
      serviceAccount = JSON.parse(fs.readFileSync(serviceAccountPath, "utf8"));
    } else if (process.env.FIREBASE_SERVICE_ACCOUNT_BASE64) {
      serviceAccount = JSON.parse(
        Buffer.from(rawServiceAccount, "base64").toString("utf8"),
      );
    } else {
      serviceAccount = JSON.parse(rawServiceAccount);
    }
  } catch (error) {
    console.warn(
      `Firebase Admin credentials could not be parsed: ${error.message}`,
    );
    return null;
  }

  if (serviceAccount.private_key) {
    serviceAccount.private_key = serviceAccount.private_key.replace(
      /\\n/g,
      "\n",
    );
  }

  return serviceAccount;
};

const initializeFirebaseAdmin = () => {
  if (getApps().length) return getApps()[0];

  const serviceAccount = parseServiceAccount();

  if (!serviceAccount) {
    console.warn(
      "Firebase Admin is not configured. Push notifications disabled.",
    );
    return null;
  }

  return initializeApp({
    credential: cert(serviceAccount),
  });
};

const firebaseApp = initializeFirebaseAdmin();

const getFirebaseMessaging = () => {
  if (!firebaseApp) return null;

  return getMessaging(firebaseApp);
};

module.exports = {
  getFirebaseMessaging,
};
