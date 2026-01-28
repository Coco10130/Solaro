const express = require("express");
const router = express.Router();
const {
  generateHoroscope,
  getPersonalNumber,
} = require("../controllers/horoscopeController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/generate/daily", generateHoroscope);

router.get("/v1/personal-number", getPersonalNumber);

module.exports = router;
