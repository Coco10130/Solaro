const express = require("express");
const router = express.Router();
const {
  createUserInfo,
  getProfile,
} = require("../controllers/ProfileController");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");

router.use(clientAuthMiddleware);

router.post("/v1/user/info", createUserInfo);

router.get("/v1/user", getProfile);

module.exports = router;
