const express = require("express");
const router = express.Router();
const {
  // getCategories,
  // getCategoryQuestions,
  // getPersonalizedQuestions,
  // getAllPersonalizedQuestions,
  askQuestion,
  // getQuickInsight,
  // getInsightHistory,
  // getTodayInsights,
  // saveInsight,
  // unsaveInsight,
  // getSavedInsights,
  // checkIfSaved,
} = require("../controllers/voidController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

// Apply auth middleware to all routes
router.use(clientAuthMiddleware);

// // Get all categories with their info
// router.get("/v1/categories", getCategories);

// // Get suggested questions for a category (static fallback)
// router.get("/v1/categories/:category/questions", getCategoryQuestions);

// // Get PERSONALIZED questions for a single category (AI-generated)
// router.post("/v1/personalized-questions", getPersonalizedQuestions);

// // Get PERSONALIZED questions for ALL categories at once (AI-generated)
// router.post("/v1/all-personalized-questions", getAllPersonalizedQuestions);

// Ask a question (main feature)
router.post("/v1/ask", askQuestion);

// // Get quick insight for a category
// router.post("/v1/quick-insight", getQuickInsight);

// // Get all today's insights (for home screen)
// router.post("/v1/today-insights", getTodayInsights);

// // Get insight history (auto-deletes after 30 days)
// router.get("/v1/history", getInsightHistory);

// // ============ SAVED/FAVORITES ============
// // Save an insight to favorites (permanent)
// router.post("/v1/save", saveInsight);

// // Get all saved insights
// router.get("/v1/saved", getSavedInsights);

// // Check if an insight is saved (by insight ID)
// router.get("/v1/check-saved/:id", checkIfSaved);

// // Remove from saved (by saved ID)
// router.delete("/v1/delete-saved/:id", unsaveInsight);

module.exports = router;
