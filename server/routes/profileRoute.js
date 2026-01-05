const express = require("express");
const router = express.Router();
const {
  updateProfile,
  createUserInfo,
  getProfile,
} = require("../controllers/profileController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.post("/v1/user/info", createUserInfo);

router.get("/v1/user", getProfile);

router.put("/v1/user", updateProfile);

module.exports = router;
