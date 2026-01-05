const express = require("express");
const router = express.Router();
const {
  getNatalSummary,
  getElementalBalance,
  getPlanetaryHours,
  getCosmicTips,
  getLunarEvents,
  getDailyGuidance,
  getPersonalizedDailyCosmicInsight,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal-summary", getNatalSummary);

router.get("/v1/planetary-hours", getPlanetaryHours);

router.post("/v1/elemental-balance", getElementalBalance);

router.post("/v1/cosmic-tips", getCosmicTips);

router.post("/v1/daily-guidance", getDailyGuidance);

router.post("/v1/lunar-events", getLunarEvents);

router.post(
  "/v1/cosmic-insight/personalized",
  getPersonalizedDailyCosmicInsight
);

module.exports = router;
