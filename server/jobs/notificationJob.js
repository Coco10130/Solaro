const { DateTime } = require("luxon");
const UserDetails = require("../models/userDetailsModel");
const {
  notifyHoroscopeReady,
  notifyReadingReady,
} = require("../services/notificationService");

const JOB_INTERVAL_MS = 60 * 60 * 1000;
const HOROSCOPE_NOTIFICATION_HOUR = Number(
  process.env.HOROSCOPE_NOTIFICATION_HOUR || 7,
);

const READING_NOTIFICATION_HOUR = Number(
  process.env.READING_NOTIFICATION_HOUR || 8,
);

let isNotificationJobRunning = false;

const isAfterScheduledLocalHour = (timezone, scheduledHour) => {
  const localTime = DateTime.now().setZone(timezone);

  if (!localTime.isValid) return false;

  return localTime.hour >= scheduledHour;
};

const getUsersReadyForNotification = async () =>
  UserDetails.find({
    user_id: { $ne: null },
    "birth_place.timezone": { $ne: "" },
  })
    .select("user_id birth_place.timezone")
    .lean();

const runNotificationJob = async () => {
  if (isNotificationJobRunning) return;

  isNotificationJobRunning = true;

  try {
    const userDetails = await getUsersReadyForNotification();

    await Promise.all(
      userDetails.map(async (userDetail) => {
        const userId = userDetail.user_id;
        const timezone = userDetail.birth_place?.timezone || "UTC";

        if (isAfterScheduledLocalHour(timezone, HOROSCOPE_NOTIFICATION_HOUR)) {
          await notifyHoroscopeReady(userId, timezone);
        }

        if (isAfterScheduledLocalHour(timezone, READING_NOTIFICATION_HOUR)) {
          await notifyReadingReady(userId, "daily astrology reading", timezone);
        }
      }),
    );
  } catch (error) {
    console.error("Notification job failed:", error.message);
  } finally {
    isNotificationJobRunning = false;
  }
};

const startNotificationJob = () => {
  runNotificationJob();
  setInterval(runNotificationJob, JOB_INTERVAL_MS);
};

module.exports = {
  runNotificationJob,
  startNotificationJob,
};
