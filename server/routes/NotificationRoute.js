const express = require("express");
const { getNotifications } = require("../controllers/NotificationController");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");
const router = express.Router();

router.use(clientAuthMiddleware);

router.get("/v1/user", getNotifications);

module.exports = router;
