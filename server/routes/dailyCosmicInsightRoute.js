const express = require("express");
const router = express.Router();
const {
  getDailyCosmicInsight,
  // getPersonalizedDailyCosmicInsight,
  getCustomDailyCosmicInsight,
  getDailyChallenges,
} = require("../controllers/dailyCosmicInsightController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/daily", getDailyCosmicInsight);

// router.get("/v1/daily/personalized", getPersonalizedDailyCosmicInsight);

router.post("/v1/daily/custom", getCustomDailyCosmicInsight);

router.get("/v1/daily/challenges", getDailyChallenges);

module.exports = router;
