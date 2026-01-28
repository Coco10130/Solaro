const UserDetails = require("../models/userDetails");
const astrologyService = require("../services/astroService");
// const geminiService = require("../services/geminiService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpError");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const Horoscope = require("../models/horoscopeModel");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const calculatePersonalYearNumber = require("../helpers/calculatePersonalYearNumberHelper");
const calculatePersonalDayNumber = require("../helpers/calculatePersonalNumberHelper");
const personalYearMeanings = require("../constants/personalNumberMeaning");
const { DateTime } = require("luxon");

const VALID_SIGNS = [
  "aries",
  "taurus",
  "gemini",
  "cancer",
  "leo",
  "virgo",
  "libra",
  "scorpio",
  "sagittarius",
  "capricorn",
  "aquarius",
  "pisces",
];

const generateHoroscope = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });
    if (!userDetail) throw new HttpError("User not found.", 404);

    const userTimezone = userDetail.birth_place.timezone;
    const userBirthPlace = userDetail.birth_place;

    const DATE_TODAY = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");

    const existingHoroscope = await Horoscope.findOne({
      user_id: userId,
      date: DATE_TODAY,
    })
      .select("-_id -__v -user_id")
      .lean();

    if (existingHoroscope) {
      return res.status(200).json({ data: existingHoroscope, cached: true });
    }

    const normalizedSign = userDetail.zodiacSign.toLowerCase().trim();

    if (!VALID_SIGNS.includes(normalizedSign)) {
      throw new HttpError(
        `Invalid zodiac sign. Must be one of: ${VALID_SIGNS.join(", ")}`,
        400,
      );
    }

    const astroData = await astrologyService.getDailyAstrology({
      tz: getTimezoneOffset(userBirthPlace.timezone),
    });

    if (!astroData || typeof astroData !== "object") {
      throw new HttpError("Astrological data is required", 400);
    }

    const horoscopeData = await groqService.generateHoroscope(
      normalizedSign,
      astroData,
    );

    // Debug: Log what we got from Groq
    console.log(
      "Horoscope Data from Groq:",
      JSON.stringify(horoscopeData, null, 2),
    );

    // Ensure day_at_glance exists with fallback
    const dayAtGlance = horoscopeData.day_at_glance || {
      love: "A good day for honesty.",
      work: "Prioritize the one thing.",
      self: "Reset your pace tonight.",
    };

    // Validate each field exists
    if (!dayAtGlance.love || !dayAtGlance.work || !dayAtGlance.self) {
      dayAtGlance.love = dayAtGlance.love || "A good day for honesty.";
      dayAtGlance.work = dayAtGlance.work || "Prioritize the one thing.";
      dayAtGlance.self = dayAtGlance.self || "Reset your pace tonight.";
    }

    const newHoroscope = await Horoscope.create({
      user_id: userId,
      date: DATE_TODAY,
      heading: horoscopeData.heading,
      horoscope: horoscopeData.horoscope,
      tags: horoscopeData.tags,
      day_at_glance: dayAtGlance,
    });

    const responseData = {
      horoscope: newHoroscope.horoscope,
      date: newHoroscope.date,
      heading: newHoroscope.heading,
      tags: newHoroscope.tags,
      day_at_glance: newHoroscope.day_at_glance,
      created_at: newHoroscope.created_at,
      updated_at: newHoroscope.updated_at,
    };

    return res.status(200).json({ data: responseData, cached: false });
  } catch (error) {
    console.error("Generate Horoscope Error:", error);
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getPersonalNumber = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });
    if (!userDetail) throw new HttpError("User not found.", 404);

    const userTimezone = userDetail.birth_place.timezone;
    const currentYear = DateTime.now().setZone(userTimezone).year;

    const personalYearNumber = calculatePersonalYearNumber(
      userDetail.birth_date,
      currentYear,
    );

    const personalNumber = calculatePersonalDayNumber(
      userDetail.birth_date,
      personalYearNumber,
    );

    const meaning = personalYearMeanings[personalNumber];

    return res.status(200).json({
      personalNumber,
      title: meaning.title,
      summary: meaning.summary,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  generateHoroscope,
  getPersonalNumber,
};
