const groqService = require("../services/groqService");
const UserDetails = require("../models/userDetails");
const Goals = require("../models/goalsModel");

// Uses ASTRO_URL from your .env
const ASTRO_URL = process.env.ASTRO_URL || "http://127.0.0.1:5000/";

/**
 * Fetch cosmic signals from Python backend
 */
async function fetchCosmicSignals() {
  // Remove trailing slash if present, then add the endpoint
  const baseUrl = ASTRO_URL.replace(/\/$/, "");
  const response = await fetch(`${baseUrl}/cosmic-signals`);

  if (!response.ok) {
    throw new Error(`Failed to fetch cosmic signals: ${response.statusText}`);
  }

  return response.json();
}

/**
 * Calculate sun sign from birth date
 */
function getSunSignFromBirthDate(birthDate) {
  const date = new Date(birthDate);
  const month = date.getMonth() + 1;
  const day = date.getDate();

  const signs = [
    { sign: "Capricorn", start: [1, 1], end: [1, 19] },
    { sign: "Aquarius", start: [1, 20], end: [2, 18] },
    { sign: "Pisces", start: [2, 19], end: [3, 20] },
    { sign: "Aries", start: [3, 21], end: [4, 19] },
    { sign: "Taurus", start: [4, 20], end: [5, 20] },
    { sign: "Gemini", start: [5, 21], end: [6, 20] },
    { sign: "Cancer", start: [6, 21], end: [7, 22] },
    { sign: "Leo", start: [7, 23], end: [8, 22] },
    { sign: "Virgo", start: [8, 23], end: [9, 22] },
    { sign: "Libra", start: [9, 23], end: [10, 22] },
    { sign: "Scorpio", start: [10, 23], end: [11, 21] },
    { sign: "Sagittarius", start: [11, 22], end: [12, 21] },
    { sign: "Capricorn", start: [12, 22], end: [12, 31] },
  ];

  for (const { sign, start, end } of signs) {
    const [startMonth, startDay] = start;
    const [endMonth, endDay] = end;

    if (
      (month === startMonth && day >= startDay) ||
      (month === endMonth && day <= endDay)
    ) {
      return sign;
    }
  }

  return "Unknown";
}

/**
 * GET /api/cosmic-insight/v1/daily
 * Get daily cosmic insight (generic, based on current cosmic data)
 */
const getDailyCosmicInsight = async (req, res) => {
  try {
    const cosmicSignals = await fetchCosmicSignals();

    const insight = await groqService.generateDailyCosmicInsight(
      cosmicSignals,
      null
    );

    return res.status(200).json({
      success: true,
      data: insight,
    });
  } catch (error) {
    console.error("Error generating daily cosmic insight:", error);
    return res.status(500).json({
      success: false,
      errorMessage: "Failed to generate daily cosmic insight",
    });
  }
};

/**
 * GET /api/cosmic-insight/v1/daily/personalized
 * Get personalized daily cosmic insight based on authenticated user's profile
 */
const getPersonalizedDailyCosmicInsight = async (req, res) => {
  try {
    console.log("=== DEBUG req.user ===");
    console.log(req.user);

    const user = req.user;

    if (!user) {
      return res.status(401).json({
        success: false,
        errorMessage: "User not found",
      });
    }

    // Fetch user details and goals from separate collections
    const [userDetails, userGoals, cosmicSignals] = await Promise.all([
      UserDetails.findOne({ user_id: user._id }),
      Goals.findOne({ user_id: user._id }),
      fetchCosmicSignals(),
    ]);

    // Build user profile for personalization
    const userProfile = {
      sunSign: userDetails?.zodiac_sign || null,
      gender: userDetails?.gender || null,
      interests: userGoals?.interests || [],
      goalsLists: userGoals?.goals_lists || [],
    };

    const insight = await groqService.generateDailyCosmicInsight(
      cosmicSignals,
      userProfile
    );

    return res.status(200).json({
      success: true,
      data: insight,
    });
  } catch (error) {
    console.error("Error generating personalized cosmic insight:", error);
    return res.status(500).json({
      success: false,
      errorMessage: "Failed to generate personalized cosmic insight",
    });
  }
};

/**
 * POST /api/cosmic-insight/v1/daily/custom
 * Generate insight with custom parameters (for testing)
 * Body: { cosmicSignals?, userProfile? }
 */
const getCustomDailyCosmicInsight = async (req, res) => {
  try {
    const { cosmicSignals, userProfile } = req.body;

    // If no cosmic signals provided, fetch current ones
    const signals = cosmicSignals || (await fetchCosmicSignals());

    const insight = await groqService.generateDailyCosmicInsight(
      signals,
      userProfile || null
    );

    return res.status(200).json({
      success: true,
      data: insight,
    });
  } catch (error) {
    console.error("Error generating custom cosmic insight:", error);
    return res.status(500).json({
      success: false,
      errorMessage: "Failed to generate custom cosmic insight",
    });
  }
};

module.exports = {
  getDailyCosmicInsight,
  getPersonalizedDailyCosmicInsight,
  getCustomDailyCosmicInsight,
};