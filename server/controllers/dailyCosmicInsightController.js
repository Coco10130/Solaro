const groqService = require("../services/groqService");
const UserDetails = require("../models/userDetails");
const Goals = require("../models/goalsModel");
const tokenDecode = require("../helpers/tokenDecoder");

const ASTRO_URL = process.env.ASTRO_URL || "http://127.0.0.1:5000/";

async function fetchCosmicSignals() {
  const baseUrl = ASTRO_URL.replace(/\/$/, "");
  const response = await fetch(`${baseUrl}/cosmic-signals`);

  if (!response.ok) {
    throw new Error(`Failed to fetch cosmic signals: ${response.statusText}`);
  }

  return response.json();
}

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

const getDailyCosmicInsight = async (req, res) => {
  try {
    const cosmicSignals = await fetchCosmicSignals();

    const insight = await groqService.generateDailyCosmicInsight(
      cosmicSignals,
      null
    );

    return res.status(200).json({
      data: insight,
    });
  } catch (error) {
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

const getPersonalizedDailyCosmicInsight = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const [userDetails, userGoals, cosmicSignals] = await Promise.all([
      UserDetails.findOne({ user_id: userId }),
      Goals.findOne({ user_id: userId }),
      fetchCosmicSignals(),
    ]);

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
      data: insight,
    });
  } catch (error) {
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

const getCustomDailyCosmicInsight = async (req, res) => {
  try {
    const { cosmicSignals, userProfile } = req.body;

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
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

module.exports = {
  getDailyCosmicInsight,
  getPersonalizedDailyCosmicInsight,
  getCustomDailyCosmicInsight,
};
