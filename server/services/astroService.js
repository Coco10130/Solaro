const axios = require("axios");
const HttpError = require("../utils/httpError");
const getUserLocalDate = require("../utils/userLocalDate");
const { DateTime } = require("luxon");

// this is from sub-server (python) url
const ASTRO_URL = process.env.ASTRO_URL;

if (!ASTRO_URL) throw new HttpError("Missing astro url", 404);

class AstrologyService {
  async getDailyAstrology({ date = new Date(), tz = 0 }) {
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();

    const response = await axios.get(`${ASTRO_URL}/daily-astrology`, {
      params: { year, month, day, tz },
      timeout: 5000,
    });

    return response.data;
  }

  async getUserZodiacSign(date) {
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();

    const response = await axios.get(`${ASTRO_URL}/zodiac-sign`, {
      params: { year, month, day, tz },
      timeout: 5000,
    });

    return response.data;
  }

  async natalSummary(date, lon, lat, tz = 0) {
    const normalizedDate = new Date(date);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getUTCFullYear();
    const month = normalizedDate.getUTCMonth() + 1;
    const day = normalizedDate.getUTCDate();
    const hour = normalizedDate.getUTCHours();
    const minute = normalizedDate.getUTCMinutes();

    const response = await axios.get(`${ASTRO_URL}/natal-summary`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
    });

    return response.data;
  }

  async planetaryHours(date, lon, lat, tz) {
    const normalizedDate = new Date(date);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getUTCFullYear();
    const month = normalizedDate.getUTCMonth() + 1;
    const day = normalizedDate.getUTCDate();
    const hour = normalizedDate.getUTCHours();
    const minute = normalizedDate.getUTCMinutes();

    const response = await axios.get(`${ASTRO_URL}/planetary-hours`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
    });

    return response.data;
  }

  async elementalBalance(date, lon, lat, tz) {
    const normalizedDate = new Date(date);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getUTCFullYear();
    const month = normalizedDate.getUTCMonth() + 1;
    const day = normalizedDate.getUTCDate();
    const hour = normalizedDate.getUTCHours();
    const minute = normalizedDate.getUTCMinutes();

    const response = await axios.get(`${ASTRO_URL}/elemental-balance`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
    });

    return response.data;
  }

  async cosmicSignals(tz) {
    const { year, month, day } = getUserLocalDate(tz);

    const response = await axios.get(`${ASTRO_URL}/cosmic-signals`, {
      params: { year, month, day },
    });

    return response.data;
  }

  async getZodiacSign(date) {
    const normalizedDate = new Date(date);
    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();

    const response = await axios.get(`${ASTRO_URL}/zodiac-sign`, {
      params: { year, month, day },
    });

    return response.data.user_sign;
  }
<<<<<<< HEAD
  async enhancedPlanetaryHours(date, lon, lat, tz) {
    return enhancedPlanetaryHours.call(this, date, lon, lat, tz);
  }
}

async function enhancedPlanetaryHours(date, lon, lat, tz) {
  // Get basic planetary hours
  const basicHours = await this.planetaryHours(date, lon, lat, tz);

  // Import static data
  const planetaryHoursData = require("../data/planetaryHoursData");

  // Enhance each hour
  const enhancedHours = basicHours.hours.map((hour) => {
    const staticData = planetaryHoursData[hour.planet] || {};

    return {
      ...hour,
      ruling: staticData.ruling || {
        title: "Planetary Influence",
        description: "",
      },
      bestFor: staticData.bestFor || [],
      avoid: staticData.avoid || [],
      additionalInfo: {
        chakra: getPlanetChakra(hour.planet),
        crystal: getPlanetCrystal(hour.planet),
        mantra: getPlanetMantra(hour.planet),
      },
    };
  });

  return {
    hours: enhancedHours,
    metadata: {
      timezone: tz,
      calculationTime: new Date().toISOString(),
      version: "enhanced-1.0",
    },
  };
}

// Helper functions for the service
function getPlanetChakra(planet) {
  const chakraMap = {
    Sun: "Solar Plexus",
    Moon: "Sacral",
    Mercury: "Throat",
    Venus: "Heart",
    Mars: "Root",
    Jupiter: "Crown",
    Saturn: "Root",
  };
  return chakraMap[planet] || "Third Eye";
}

function getPlanetCrystal(planet) {
  const crystalMap = {
    Sun: "Citrine",
    Moon: "Moonstone",
    Mercury: "Blue Lace Agate",
    Venus: "Rose Quartz",
    Mars: "Red Jasper",
    Jupiter: "Amethyst",
    Saturn: "Black Tourmaline",
  };
  return crystalMap[planet] || "Clear Quartz";
}

function getPlanetMantra(planet) {
  const mantraMap = {
    Sun: "Om Suryaya Namaha",
    Moon: "Om Chandraya Namaha",
    Mercury: "Om Budhaya Namaha",
    Venus: "Om Shukraya Namaha",
    Mars: "Om Mangalaya Namaha",
    Jupiter: "Om Brihaspataye Namaha",
    Saturn: "Om Shanaishcharaya Namaha",
  };
  return mantraMap[planet] || "Om";
=======

  async getDailyGuidance(date, timezone) {
    const localDate = DateTime.fromISO(date, { zone: timezone });

    const year = localDate.year;
    const month = localDate.month;
    const day = localDate.day;
    const hour = localDate.hour;
    const minute = localDate.minute;

    const tz = localDate.offset / 60;

    const response = await axios.get(`${ASTRO_URL}/daily-guidance`, {
      params: { year, month, day, hour, minute, tz },
    });

    return response.data;
  }
>>>>>>> emil
}

module.exports = new AstrologyService();
