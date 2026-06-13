const { getFirebaseMessaging } = require("../lib/firebaseAdmin");
const {
  deactivateTokens,
  getActiveTokensByUserId,
} = require("./deviceTokenService");

const isInvalidTokenError = (errorCode) =>
  [
    "messaging/invalid-registration-token",
    "messaging/registration-token-not-registered",
  ].includes(errorCode);

const sendNotificationPush = async ({ userId, notification }) => {
  const messaging = getFirebaseMessaging();

  if (!messaging || !notification) return;

  try {
    const deviceTokens = await getActiveTokensByUserId(userId);
    const tokens = deviceTokens.map((deviceToken) => deviceToken.token);

    if (!tokens.length) return;

    const response = await messaging.sendEachForMulticast({
      tokens,
      notification: {
        title: notification.title,
        body: notification.body,
      },
      data: {
        notificationId: notification._id.toString(),
        type: notification.type,
      },
      android: {
        priority: "high",
      },
      apns: {
        payload: {
          aps: {
            sound: "default",
          },
        },
      },
    });

    const invalidTokens = [];

    response.responses.forEach((result, index) => {
      if (!result.success && isInvalidTokenError(result.error?.code)) {
        invalidTokens.push(tokens[index]);
      }
    });

    await deactivateTokens(invalidTokens);
  } catch (error) {
    console.error("Unable to send push notification:", error.message);
  }
};

module.exports = {
  sendNotificationPush,
};
