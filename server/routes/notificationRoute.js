const express = require("express");
const {
  getNotifications,
  markRead,
  getUnreadCount,
} = require("../controllers/notificationController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const router = express.Router();

router.use(clientAuthMiddleware);

router.get("/v1/user", getNotifications);

router.put("/v1/mark-read", markRead);

router.get("/v1/unread-count", getUnreadCount);

module.exports = router;
