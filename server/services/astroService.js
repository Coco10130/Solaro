const axios = require("axios");
const HttpError = require("../utils/httpErrorUtil");
const getUserLocalDate = require("../helpers/getUserLocalDateHelper");
const { DateTime } = require("luxon");
const {
  getPlanetChakra,
  getPlanetCrystal,
  getPlanetMantra,
} = require("../utils/planetaryUtil");
const parseBirthData = require("../helpers/parseBirthDataHelper");

const ASTRO_URL = process.env.ASTRO_URL;
const API_KEY = process.env.ASTRO_API_KEY;

if (!ASTRO_URL) throw new HttpError("Missing astro url", 404);

class AstrologyService {
  async getDailyAstrology({ birthDate = new Date(), tz = 0 }) {
    const year = birthDate.getFullYear();
    const month = birthDate.getMonth() + 1;
    const day = birthDate.getDate();

    const response = await axios.get(`${ASTRO_URL}/daily-astrology`, {
      params: { year, month, day, tz },
      timeout: 5000,
      headers: {
        "X-API-Key": API_KEY,
      },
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
      headers: {
        "X-API-Key": API_KEY,
      },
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
      headers: {
        "X-API-Key": API_KEY,
      },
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

    const response = await axios.get(`${ASTRO_URL}/planet-positions`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async elementalBalance(date, lon, lat, tz) {
    const normalizedDate = new Date(date);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/elemental-balance`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async cosmicSignals(tz) {
    const { year, month, day } = getUserLocalDate(tz);

    const response = await axios.get(`${ASTRO_URL}/cosmic-signals`, {
      params: { year, month, day },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async zodiacSign(date) {
    const normalizedDate = new Date(date);
    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();

    const response = await axios.get(`${ASTRO_URL}/zodiac-sign`, {
      params: { year, month, day },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data.user_sign;
  }
  async enhancedPlanetaryHours(date, lon, lat, tz) {
    return enhancedPlanetaryHours.call(this, date, lon, lat, tz);
  }

  async dailyGuidance(date, timezone) {
    const localDate = DateTime.fromISO(date, { zone: timezone });

    const year = localDate.year;
    const month = localDate.month;
    const day = localDate.day;
    const hour = localDate.hour;
    const minute = localDate.minute;

    const tz = localDate.offset / 60;

    const response = await axios.get(`${ASTRO_URL}/daily-guidance`, {
      params: { year, month, day, hour, minute, tz },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async lunarEvents(date) {
    const normalizedDate = new Date(date);
    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();

    const response = await axios.get(`${ASTRO_URL}/lunar-event`, {
      params: { year, month, day },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return {
      lunar_day: response.data.lunar_day,
      next_event: response.data.next_event,
    };
  }

  async elementalTips(date, lon, lat, tz) {
    const normalizedDate = new Date(date);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/balance-tips`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async compatibilityCalculations(personA, personB, relationshipType) {
    const payload = {
      personA: parseBirthData(personA),
      personB: parseBirthData(personB),
      relationshipType: relationshipType,
    };

    const response = await axios.post(
      `${ASTRO_URL}/compatibility-calculation`,
      payload,
      {
        headers: {
          "Content-Type": "application/json",
          "X-API-Key": API_KEY,
        },
        timeout: 15_000,
      },
    );

    return response.data;
  }

  async generateHouseData(birthDate, lon, lat, tz) {
    const normalizedDate = new Date(birthDate);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/house-placements`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async natalChart(userBirthDate, lat, lon, tz) {
    const normalizedDate = new Date(userBirthDate);

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();
    // console.log(year, month, day, hour, minute);

    const response = await axios.get(`${ASTRO_URL}/natal-chart`, {
      params: { year, month, day, lon, lat, tz, minute, hour },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async planetaryRetrograde(tz) {
    const response = await axios.get(`${ASTRO_URL}/active-retrogrades`, {
      params: { tz },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data.active_retrogrades[0];
  }

  async aspectsAndPoints(userBirthDate, lat, lon, tz) {
    const normalizedDate = new Date(userBirthDate);

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/aspects-points`, {
      params: { year, month, day, hour, minute, lat, lon, tz },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async transits(userBirthDate, lat, lon, tz, transitDate = null) {
    const normalizedDate = new Date(userBirthDate);

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();
    const transitParams = transitDate
      ? {
          transit_year: transitDate.year,
          transit_month: transitDate.month,
          transit_day: transitDate.day,
          transit_tz: tz,
        }
      : {};

    const response = await axios.get(`${ASTRO_URL}/transits`, {
      params: {
        year,
        month,
        day,
        hour,
        minute,
        lat,
        lon,
        tz,
        ...transitParams,
      },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async natalPlanet(userBirthDate, lon, lat, tz, planet) {
    const normalizedDate = new Date(userBirthDate);

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/natal-planet`, {
      params: { year, month, day, hour, minute, lat, lon, tz, planet },
      headers: {
        "X-API-Key": API_KEY,
      },
    });

    return response.data;
  }

  async chartPlanets(birthDate, lat, lon, tz) {
    const normalizedDate = new Date(birthDate);

    if (isNaN(normalizedDate.getTime())) {
      throw new HttpError("Invalid birth_date format", 400);
    }

    const year = normalizedDate.getFullYear();
    const month = normalizedDate.getMonth() + 1;
    const day = normalizedDate.getDate();
    const hour = normalizedDate.getHours();
    const minute = normalizedDate.getMinutes();

    const response = await axios.get(`${ASTRO_URL}/chart-planets`, {
      params: { year, month, day, hour, minute, lat, lon, tz },
      headers: { "X-API-Key": API_KEY },
    });

    return response.data;
  }
}

async function enhancedPlanetaryHours(date, lon, lat, tz) {
  const basicHours = await this.planetaryHours(date, lon, lat, tz);

  const planetaryHoursData = require("../data/planetaryHoursData");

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

module.exports = new AstrologyService();
