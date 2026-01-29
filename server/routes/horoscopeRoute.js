const express = require("express");
const router = express.Router();
const {
  generateHoroscope,
  getPersonalNumber,
  calculateNumerology,
  getDailyAffirmation,
} = require("../controllers/horoscopeController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/generate/daily", generateHoroscope);

router.get("/v1/personal-number", getPersonalNumber);

router.get("/v1/daily-affirmation", getDailyAffirmation);

router.get("/v1/calculate/numerology", calculateNumerology);

module.exports = router;
