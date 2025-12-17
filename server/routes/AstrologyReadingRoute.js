const express = require("express");
const router = express.Router();
const {
  getNatalSummary,
  getElementalBalance,
  getPlanetaryHours,
  getCosmicTips,
} = require("../controllers/AstrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal-summary", getNatalSummary);

router.get("/v1/planetary-hours", getPlanetaryHours);

router.get("/v1/elemental-balance", getElementalBalance);

router.get("/v1/cosmic-tips", getCosmicTips);

module.exports = router;
