const express = require("express");
const router = express.Router();
const {
  getNatalSummary,
  getElementalBalance,
  getPlanetaryHours,
  getCosmicTips,
  getDailyGuidance,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal-summary", getNatalSummary);

router.get("/v1/planetary-hours", getPlanetaryHours);

router.get("/v1/elemental-balance", getElementalBalance);

router.get("/v1/cosmic-tips", getCosmicTips);

router.post("/v1/daily-guidance", getDailyGuidance);

module.exports = router;
