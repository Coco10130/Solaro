const express = require("express");
const {
  getNotifications,
  markRead,
  getUnreadCount,
  markSingleNotificationRead,
} = require("../controllers/notificationController");
const {
  registerNotificationToken,
  removeNotificationToken,
} = require("../controllers/deviceTokenController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const router = express.Router();

router.use(clientAuthMiddleware);

router.get("/v1/user", getNotifications);

router.put("/v1/mark-read", markRead);

router.get("/v1/unread-count", getUnreadCount);

router.put("/v1/mark-read/:notificationId", markSingleNotificationRead);

router.post("/v1/device-token/register", registerNotificationToken);

router.delete("/v1/device-token/remove", removeNotificationToken);

module.exports = router;
