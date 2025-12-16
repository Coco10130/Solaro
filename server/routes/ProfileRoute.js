const express = require("express");
const router = express.Router();
const { createUserInfo } = require("../controllers/ProfileController");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");

router.use(clientAuthMiddleware);

router.post("/v1/user/info", createUserInfo);

module.exports = router;
