const Notification = require("../models/notificationModel");
const { DateTime } = require("luxon");
const { sendNotificationPush } = require("./pushNotificationService");

const createUserNotification = async ({ userId, type, title, body }) => {
  try {
    const notification = await Notification.create({
      user_id: userId,
      type,
      title,
      body,
    });

    await sendNotificationPush({
      userId,
      notification,
    });

    return notification;
  } catch (error) {
    console.error("Unable to create notification:", error.message);
    return null;
  }
};

const createDailyUserNotification = async ({
  userId,
  type,
  title,
  body,
  timezone = "UTC",
}) => {
  try {
    const now = DateTime.now().setZone(timezone);
    const startOfDay = now.startOf("day").toUTC().toJSDate();
    const endOfDay = now.endOf("day").toUTC().toJSDate();

    const existingNotification = await Notification.findOne({
      user_id: userId,
      type,
      title,
      created_at: {
        $gte: startOfDay,
        $lte: endOfDay,
      },
    }).lean();

    if (existingNotification) return existingNotification;

    return await createUserNotification({
      userId,
      type,
      title,
      body,
    });
  } catch (error) {
    console.error("Unable to create daily notification:", error.message);
    return null;
  }
};

const notifyHoroscopeReady = async (userId, timezone) =>
  createDailyUserNotification({
    userId,
    type: "horoscope",
    title: "Your horoscope is ready",
    body: "Your daily horoscope has been prepared and is ready to view.",
    timezone,
  });

const notifyReadingReady = async (
  userId,
  readingName = "astrology reading",
  timezone,
) =>
  createDailyUserNotification({
    userId,
    type: "reading",
    title: "Your reading is ready",
    body: `Your ${readingName} has been prepared and is ready to view.`,
    timezone,
  });

module.exports = {
  createDailyUserNotification,
  createUserNotification,
  notifyHoroscopeReady,
  notifyReadingReady,
};
