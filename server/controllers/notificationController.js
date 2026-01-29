const Notification = require("../models/notificationModel");
const tokenDecode = require("../helpers/tokenDecoderHelper");

const getNotifications = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const notifications = await Notification.findById({ receiver_id: userId });

    return res.status(200).json({ data: notifications });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = { getNotifications };
