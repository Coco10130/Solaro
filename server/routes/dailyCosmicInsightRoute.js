const express = require("express");
const router = express.Router();
const {
  getDailyCosmicInsight,
  getPersonalizedDailyCosmicInsight,
  getCustomDailyCosmicInsight,
} = require("../controllers/dailyCosmicInsightController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

// All routes require authentication
router.use(clientAuthMiddleware);

/**
 * @route   GET /api/cosmic-insight/v1/daily
 * @desc    Get generic daily cosmic insight
 * @access  Private (requires JWT)
 */
router.get("/v1/daily", getDailyCosmicInsight);

/**
 * @route   GET /api/cosmic-insight/v1/daily/personalized
 * @desc    Get personalized daily cosmic insight based on user profile
 * @access  Private (requires JWT)
 */
router.get("/v1/daily/personalized", getPersonalizedDailyCosmicInsight);

/**
 * @route   POST /api/cosmic-insight/v1/daily/custom
 * @desc    Generate insight with custom cosmic signals and user profile
 * @access  Private (requires JWT)
 */
router.post("/v1/daily/custom", getCustomDailyCosmicInsight);

module.exports = router;