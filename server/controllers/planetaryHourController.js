const UserDetails = require("../models/userDetailsModel");
const astrologyService = require("../services/astroService");
const planetaryHoursData = require("../data/planetaryHoursData");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");

// Function 1: Get Enhanced Planetary Hours (all hours)
const getEnhancedPlanetaryHours = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;

    // Get planetary hours from astrology service
    const planetaryHours = await astrologyService.planetaryHours(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone),
    );

    // Enhance each hour with static data
    const enhancedHours = planetaryHours.hours.map((hour) => {
      const planetData = planetaryHoursData[hour.planet];

      if (!planetData) {
        // Return basic data if planet not found in static data
        return {
          ...hour,
          ruling: {
            title: "Planetary Influence",
            description:
              "Astrological influence of this planet during this hour.",
          },
          bestFor: [],
          avoid: [],
          metadata: "No additional data available",
        };
      }

      return {
        ...hour,
        ruling: planetData.ruling,
        bestFor: planetData.bestFor,
        avoid: planetData.avoid,
        metadata: {
          isPersonalized: true,
          dataSource: "combined",
          planetType: getPlanetType(hour.planet),
          element: getPlanetElement(hour.planet),
        },
      };
    });

    // Get current hour index
    const currentHourIndex = enhancedHours.findIndex((hour) => hour.is_current);

    // Get next 3 hours for recommendations
    const upcomingHours = enhancedHours
      .slice(currentHourIndex + 1, currentHourIndex + 4)
      .map((hour) => ({
        time: hour.time,
        planet: hour.planet,
        icon: hour.icon,
        is_day: hour.is_day,
        bestFor: hour.bestFor.slice(0, 3), // Top 3 recommendations
      }));

    const response = {
      data: enhancedHours,
      recommendations: {
        currentBestFor:
          enhancedHours[currentHourIndex]?.bestFor.slice(0, 5) || [],
        currentAvoid: enhancedHours[currentHourIndex]?.avoid.slice(0, 3) || [],
        upcomingHours,
        summary: {
          dayHours: enhancedHours.filter((h) => h.is_day).length,
          nightHours: enhancedHours.filter((h) => !h.is_day).length,
          dominantPlanet: getDominantPlanet(enhancedHours),
          peakHours: getPeakHours(enhancedHours),
        },
      },
    };

    return res.status(200).json(response);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    console.error("Enhanced Planetary Hours Error:", error);
    return res.status(500).json({ serverError: error.message });
  }
};

// Function 2: Get Enhanced Single Planet Data
const getEnhancedPlanetData = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { planet } = req.params;

    // Get user details
    const userDetail = await UserDetails.findOne({ user_id: userId });
    if (!userDetail) throw new HttpError("User not found", 404);

    // Get planetary hours to find current planet info
    const userBirthPlace = userDetail.birth_place;
    const planetaryHours = await astrologyService.planetaryHours(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone),
    );

    // Find the planet's current hour data
    const planetHour = planetaryHours.hours.find(
      (hour) => hour.planet.toLowerCase() === planet.toLowerCase(),
    );

    // Get static data for the planet
    const staticData = planetaryHoursData[planet] || {};

    if (!planetHour && !staticData.ruling) {
      throw new HttpError(`No data found for planet: ${planet}`, 404);
    }

    // Build enhanced response
    const enhancedPlanetData = {
      planet: planet,
      // Include planetary hour data if available
      ...(planetHour
        ? {
            currentHourData: {
              is_current: planetHour.is_current,
              time: planetHour.time,
              elapsed_minutes: planetHour.elapsed_minutes,
              remaining_minutes: planetHour.remaining_minutes,
              progress_percent: planetHour.progress_percent,
              is_day: planetHour.is_day,
              color1: planetHour.color1,
              color2: planetHour.color2,
              icon: planetHour.icon,
            },
          }
        : {}),
      // Static data
      ruling: staticData.ruling || {
        title: `${planet} Planetary Influence`,
        description: `Astrological influence of ${planet} planet.`,
      },
      bestFor: staticData.bestFor || [],
      avoid: staticData.avoid || [],
      // Additional metadata
      metadata: {
        planetType: getPlanetType(planet),
        element: getPlanetElement(planet),
        modality: getPlanetModality(planet),
        rulingZodiac: getPlanetRulingZodiac(planet),
        houseRulership: getPlanetHouseRulership(planet),
        exaltation: getPlanetExaltation(planet),
        detriment: getPlanetDetriment(planet),
        fall: getPlanetFall(planet),
        dayRuler: isDayRuler(planet),
        nightRuler: isNightRuler(planet),
      },
      // Timing information
      timing: {
        bestDay: getPlanetBestDay(planet),
        bestHour: getPlanetBestHour(planet),
        cycleDuration: getPlanetCycle(planet),
        retrogrades: getPlanetRetrogradeInfo(planet),
      },
      // Personal insights based on user data
      personalInsights: await getPersonalInsights(planet, userDetail),
      // Affirmations
      affirmations: getPlanetAffirmations(planet),
    };

    return res.status(200).json({
      success: true,
      data: enhancedPlanetData,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        error: error.message,
      });
    }
    console.error("Enhanced Planet Data Error:", error);
    return res.status(500).json({
      success: false,
      error: "Internal server error",
    });
  }
};

// Helper functions for getEnhancedPlanetaryHours
function getPlanetType(planet) {
  const personalPlanets = ["Sun", "Moon", "Mercury", "Venus", "Mars"];
  const socialPlanets = ["Jupiter", "Saturn"];
  const outerPlanets = ["Uranus", "Neptune", "Pluto"];

  if (personalPlanets.includes(planet)) return "personal";
  if (socialPlanets.includes(planet)) return "social";
  return "generational";
}

function getPlanetElement(planet) {
  const elementMap = {
    Sun: "Fire",
    Moon: "Water",
    Mercury: "Air",
    Venus: "Earth",
    Mars: "Fire",
    Jupiter: "Fire",
    Saturn: "Earth",
  };
  return elementMap[planet] || "Unknown";
}

function getDominantPlanet(hours) {
  const planetCount = {};
  hours.forEach((hour) => {
    planetCount[hour.planet] = (planetCount[hour.planet] || 0) + 1;
  });

  return Object.entries(planetCount)
    .sort(([, a], [, b]) => b - a)
    .map(([planet, count]) => ({ planet, count }))[0];
}

function getPeakHours(hours) {
  return hours
    .filter((hour) => hour.progress_percent >= 70 || hour.is_current)
    .map((hour) => ({
      time: hour.time,
      planet: hour.planet,
      intensity:
        hour.progress_percent >= 90
          ? "high"
          : hour.progress_percent >= 70
            ? "medium"
            : "low",
    }));
}

// Helper functions for getEnhancedPlanetData
function getPlanetModality(planet) {
  const modalityMap = {
    Sun: "fixed",
    Moon: "mutable",
    Mercury: "mutable",
    Venus: "fixed",
    Mars: "cardinal",
    Jupiter: "mutable",
    Saturn: "cardinal",
    Uranus: "fixed",
    Neptune: "mutable",
    Pluto: "fixed",
  };
  return modalityMap[planet] || "variable";
}

function getPlanetRulingZodiac(planet) {
  const zodiacMap = {
    Sun: "Leo",
    Moon: "Cancer",
    Mercury: "Gemini, Virgo",
    Venus: "Taurus, Libra",
    Mars: "Aries, Scorpio",
    Jupiter: "Sagittarius, Pisces",
    Saturn: "Capricorn, Aquarius",
    Uranus: "Aquarius",
    Neptune: "Pisces",
    Pluto: "Scorpio",
  };
  return zodiacMap[planet] || "Various";
}

function getPlanetHouseRulership(planet) {
  const houseMap = {
    Sun: "5th House (Creativity, Romance)",
    Moon: "4th House (Home, Family)",
    Mercury: "3rd House (Communication), 6th House (Health)",
    Venus: "2nd House (Values), 7th House (Partnerships)",
    Mars: "1st House (Self), 8th House (Transformation)",
    Jupiter: "9th House (Philosophy), 12th House (Spirituality)",
    Saturn: "10th House (Career), 11th House (Community)",
    Uranus: "11th House (Innovation)",
    Neptune: "12th House (Dreams)",
    Pluto: "8th House (Power)",
  };
  return houseMap[planet] || "Various Houses";
}

function getPlanetExaltation(planet) {
  const exaltationMap = {
    Sun: "Aries (19°)",
    Moon: "Taurus (3°)",
    Mercury: "Virgo (15°)",
    Venus: "Pisces (27°)",
    Mars: "Capricorn (28°)",
    Jupiter: "Cancer (15°)",
    Saturn: "Libra (21°)",
    Uranus: "Scorpio",
    Neptune: "Leo",
    Pluto: "Pisces",
  };
  return exaltationMap[planet] || "None";
}

function getPlanetDetriment(planet) {
  const detrimentMap = {
    Sun: "Aquarius",
    Moon: "Capricorn",
    Mercury: "Sagittarius, Pisces",
    Venus: "Aries, Scorpio",
    Mars: "Libra, Taurus",
    Jupiter: "Gemini, Virgo",
    Saturn: "Cancer, Leo",
    Uranus: "Leo",
    Neptune: "Virgo",
    Pluto: "Taurus",
  };
  return detrimentMap[planet] || "None";
}

function getPlanetFall(planet) {
  const fallMap = {
    Sun: "Libra (19°)",
    Moon: "Scorpio (3°)",
    Mercury: "Pisces (15°)",
    Venus: "Virgo (27°)",
    Mars: "Cancer (28°)",
    Jupiter: "Capricorn (15°)",
    Saturn: "Aries (21°)",
    Uranus: "Taurus",
    Neptune: "Aquarius",
    Pluto: "Virgo",
  };
  return fallMap[planet] || "None";
}

function isDayRuler(planet) {
  const dayRulers = ["Sun", "Jupiter", "Saturn"];
  return dayRulers.includes(planet);
}

function isNightRuler(planet) {
  const nightRulers = ["Moon", "Venus", "Mars"];
  return nightRulers.includes(planet);
}

function getPlanetBestDay(planet) {
  const dayMap = {
    Sun: "Sunday",
    Moon: "Monday",
    Mars: "Tuesday",
    Mercury: "Wednesday",
    Jupiter: "Thursday",
    Venus: "Friday",
    Saturn: "Saturday",
  };
  return dayMap[planet] || "Every day";
}

function getPlanetBestHour(planet) {
  const hourMap = {
    Sun: "1st hour after sunrise",
    Moon: "2nd hour after sunrise",
    Mars: "3rd hour after sunrise",
    Mercury: "4th hour after sunrise",
    Jupiter: "5th hour after sunrise",
    Venus: "6th hour after sunrise",
    Saturn: "7th hour after sunrise",
  };
  return hourMap[planet] || "Varies by day";
}

function getPlanetCycle(planet) {
  const cycleMap = {
    Sun: "365 days",
    Moon: "27.3 days",
    Mercury: "88 days",
    Venus: "225 days",
    Mars: "687 days",
    Jupiter: "12 years",
    Saturn: "29.5 years",
    Uranus: "84 years",
    Neptune: "165 years",
    Pluto: "248 years",
  };
  return cycleMap[planet] || "Orbital period";
}

function getPlanetRetrogradeInfo(planet) {
  const retrogradeMap = {
    Mercury: "3-4 times per year, 3 weeks each",
    Venus: "Every 18 months, 40 days each",
    Mars: "Every 2 years, 2-3 months each",
    Jupiter: "Once per year, 4 months each",
    Saturn: "Once per year, 4.5 months each",
    Uranus: "Once per year, 5 months each",
    Neptune: "Once per year, 5 months each",
    Pluto: "Once per year, 5-6 months each",
  };
  return retrogradeMap[planet] || "Rarely or never retrograde";
}

function getPlanetAffirmations(planet) {
  const affirmationMap = {
    Sun: [
      "I radiate confidence and vitality",
      "My personal power shines brightly",
      "I am a leader in my own life",
    ],
    Moon: [
      "I trust my intuition completely",
      "My emotions guide me wisely",
      "I nurture myself and others with love",
    ],
    Mercury: [
      "I communicate clearly and effectively",
      "My mind is sharp and focused",
      "I learn and adapt with ease",
    ],
    Venus: [
      "I attract love and beauty into my life",
      "My relationships are harmonious",
      "I appreciate and create beauty everywhere",
    ],
    Mars: [
      "I take bold action toward my goals",
      "My courage fuels my success",
      "I channel my energy constructively",
    ],
    Jupiter: [
      "Abundance flows to me easily",
      "I expand into greater opportunities",
      "Luck follows my positive intentions",
    ],
    Saturn: [
      "My discipline creates lasting results",
      "I build strong foundations",
      "Structure brings me freedom",
    ],
  };
  return (
    affirmationMap[planet] || [
      `I align with the energy of ${planet}`,
      `${planet}'s wisdom guides me`,
      "I embrace celestial influences",
    ]
  );
}

async function getPersonalInsights(planet, userDetail) {
  // This could be expanded with actual astrological calculations
  // For now, returning basic insights
  return {
    general: `${planet} influences your ${getRandomLifeArea()} today`,
    recommendation: `Consider focusing on ${getRandomFocusArea(planet)}`,
    caution: `Be mindful of ${getRandomCaution(planet)}`,
    energyLevel: getRandomEnergyLevel(),
    compatibility: getRandomCompatibility(planet),
  };
}

function getRandomLifeArea() {
  const areas = [
    "creative expression",
    "emotional well-being",
    "communication style",
    "relationships",
    "career ambitions",
    "financial matters",
    "spiritual growth",
    "personal development",
  ];
  return areas[Math.floor(Math.random() * areas.length)];
}

function getRandomFocusArea(planet) {
  const focusMap = {
    Sun: ["personal goals", "self-expression", "leadership"],
    Moon: ["self-care", "family", "emotional needs"],
    Mercury: ["learning", "communication", "organization"],
    Venus: ["relationships", "beauty", "values"],
    Mars: ["action", "passion", "initiative"],
    Jupiter: ["expansion", "optimism", "growth"],
    Saturn: ["discipline", "structure", "responsibility"],
  };
  const areas = focusMap[planet] || [
    "personal development",
    "balance",
    "awareness",
  ];
  return areas[Math.floor(Math.random() * areas.length)];
}

function getRandomCaution(planet) {
  const cautionMap = {
    Sun: ["ego conflicts", "overconfidence", "burnout"],
    Moon: ["emotional reactivity", "oversensitivity", "mood swings"],
    Mercury: ["miscommunication", "scattered thinking", "gossip"],
    Venus: ["people-pleasing", "superficiality", "dependency"],
    Mars: ["impulsiveness", "aggression", "hastiness"],
    Jupiter: ["over-optimism", "excess", "over-promising"],
    Saturn: ["pessimism", "restriction", "fear"],
  };
  const cautions = cautionMap[planet] || [
    "imbalance",
    "resistance",
    "negativity",
  ];
  return cautions[Math.floor(Math.random() * cautions.length)];
}

function getRandomEnergyLevel() {
  const levels = ["low", "moderate", "high", "variable", "peaking"];
  return levels[Math.floor(Math.random() * levels.length)];
}

function getRandomCompatibility(planet) {
  const compatibilities = [
    "well-aligned with current transits",
    "harmonious with your natal chart",
    "creating positive friction for growth",
    "in supportive aspect",
    "challenging but beneficial",
  ];
  return compatibilities[Math.floor(Math.random() * compatibilities.length)];
}

// Export both functions
module.exports = {
  getEnhancedPlanetaryHours,
  getEnhancedPlanetData,
};
