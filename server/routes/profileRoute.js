const express = require("express");
const router = express.Router();
const {
  createUserInfo,
  getProfile,
} = require("../controllers/profileController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.post("/v1/user/info", createUserInfo);

router.get("/v1/user", getProfile);

module.exports = router;
