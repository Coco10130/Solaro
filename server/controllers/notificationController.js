const Notification = require("../models/notificationModel");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const HttpError = require("../utils/httpErrorUtil");

const getNotifications = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const notifications = await Notification.find({ user_id: userId }).sort({
      created_at: -1,
    });

    return res.status(200).json({ data: notifications });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const markRead = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const unreadNotifications = await Notification.find({
      user_id: userId,
      is_read: false,
    });

    await Notification.updateMany(
      { user_id: userId, is_read: false },
      { $set: { is_read: true } },
    );

    return res.status(200).json({
      message: `${unreadNotifications.length} notifications marked as read`,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const markSingleNotificationRead = async (req, res) => {
  try {
    const { notificationId } = req.params;
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const notification = await Notification.findOneAndUpdate(
      { _id: notificationId, user_id: userId },
      { $set: { is_read: true } },
      { returnDocument: "after" },
    );

    return res.status(200).json({ data: notification });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getUnreadCount = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const notifications = await Notification.find({
      user_id: userId,
      is_read: false,
    });

    return res.status(200).json({ unreadCount: notifications.length });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  getNotifications,
  markRead,
  getUnreadCount,
  markSingleNotificationRead,
};
