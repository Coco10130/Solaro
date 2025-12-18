const express = require("express");
const { getNotifications } = require("../controllers/notificationController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const router = express.Router();

router.use(clientAuthMiddleware);

router.get("/v1/user", getNotifications);

module.exports = router;
