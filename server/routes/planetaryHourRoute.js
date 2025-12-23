const express = require("express");
const router = express.Router();
const { 
  getEnhancedPlanetaryHours,
  getEnhancedPlanetData 
} = require("../controllers/planetaryHourController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

// Enhanced planetary hours with static data
router.get("/v1/enhanced-planetary-hours", getEnhancedPlanetaryHours);

// Enhanced single planet data with personalized insights
router.get("/v1/enhanced-planetary-data/:planet", getEnhancedPlanetData);

// Optional: Legacy endpoint for basic static data
router.get("/v1/planetary-data/:planet", (req, res) => {
  const { planet } = req.params;
  const planetaryHoursData = require("../data/planetaryHoursData");
  
  if (!planetaryHoursData[planet]) {
    return res.status(404).json({ 
      success: false, 
      error: "Planet not found" 
    });
  }
  
  res.json({
    success: true,
    planet: planet,
    data: planetaryHoursData[planet],
    note: "This is static data only. Use /enhanced-planetary-data/:planet for personalized insights."
  });
});

module.exports = router;