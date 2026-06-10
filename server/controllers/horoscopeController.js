const UserDetails = require("../models/userDetailsModel");
const Affirmation = require("../models/affirmationModel");
const NumberInterpretation = require("../models/numberInterpretationModel");
const User = require("../models/userModel");
const astrologyService = require("../services/astroService");
// const geminiService = require("../services/geminiService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpErrorUtil");
const AffirmationService = require("../services/affirmationService");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const Horoscope = require("../models/horoscopeModel");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const calculatePersonalYearNumber = require("../helpers/calculatePersonalYearNumberHelper");
const calculatePersonalDayNumber = require("../helpers/calculatePersonalNumberHelper");
const personalYearMeanings = require("../constants/personalNumberMeaning");
const {
  NumerologyCalculator,
} = require("../services/numerologyCalculatorService");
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

const getSubscriptionDepth = (userDetails) => {
  const subscriptionTier = userDetails.subscription_tier || "";
  const subscriptionStatus = userDetails.subscription_status || "";

  if (subscriptionTier === "premium" && subscriptionStatus === "active") {
    return "premium";
  }

  return "free";
};

const generateHoroscope = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });
    if (!userDetail) throw new HttpError("User not found.", 404);

    const userBirthDate = new Date(userDetail.birth_date);
    const userBirthPlace = userDetail.birth_place;
    const userTimezone = userBirthPlace.timezone;

    const DATE_TODAY = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");

    const existingHoroscope = await Horoscope.findOne({
      user_id: userId,
      date: DATE_TODAY,
    })
      .select("-_id -__v -user_id -created_at -updated_at -date")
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
      birthDate: userBirthDate,
      tz: getTimezoneOffset(userBirthPlace.timezone),
    });

    if (!astroData || typeof astroData !== "object") {
      throw new HttpError("Astrological data is required", 400);
    }

    const horoscopeData = await groqService.generateHoroscope(
      normalizedSign,
      astroData,
    );

    const rawTodayFocus = horoscopeData.today_focus;

    const todayFocus = {
      horoscope: rawTodayFocus.message,
      tags: rawTodayFocus.tags,
      heading: rawTodayFocus.heading,
    };

    const newHoroscope = await Horoscope.findOneAndUpdate(
      { user_id: userId, date: DATE_TODAY },
      {
        user_id: userId,
        date: DATE_TODAY,
        today_focus: todayFocus,
        day_at_glance: horoscopeData.day_at_glance,
      },
      { upsert: true, new: true },
    );

    const responseData = {
      date: newHoroscope.date,
      today_focus: newHoroscope.today_focus,
      day_at_glance: newHoroscope.day_at_glance,
      created_at: newHoroscope.created_at,
      updated_at: newHoroscope.updated_at,
    };

    return res.status(200).json({ data: responseData, cached: false });
  } catch (error) {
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

const getDailyAffirmation = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found.", 404);

    const userTimezone = userDetail.birth_place.timezone;
    const DATE_TODAY = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");

    const cachedAffirmation = await Affirmation.findOne({
      user_id: userId,
      date: DATE_TODAY,
    })
      .select("affirmation -_id")
      .lean();

    if (cachedAffirmation) {
      return res.status(200).json({ data: cachedAffirmation, cached: true });
    }

    const affirmation = await AffirmationService.getDailyAffirmation();

    await Affirmation.findOneAndUpdate(
      { user_id: userId, date: DATE_TODAY },
      {
        user_id: userId,
        affirmation: affirmation.affirmation,
        date: DATE_TODAY,
      },
      { upsert: true },
    );

    return res.status(200).json({ data: affirmation, cached: false });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

const calculateNumerology = async (req, res) => {
  try {
    const numerologyService = new NumerologyCalculator();
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const user = await User.findById(userId).lean();
    const userDetail = await UserDetails.findOne({ user_id: userId }).lean();
    if (!userDetail || !user) throw new HttpError("User not found.", 404);

    const birthDate = new Date(userDetail.birth_date);
    const fullName = user.full_name;
    const birthMonth = birthDate.getMonth() + 1;
    const birthDay = birthDate.getDate();
    const birthYear = birthDate.getFullYear();
    const userTimezone = userDetail.birth_place.timezone;

    const lifePath = numerologyService.calculateLifePath(
      birthMonth,
      birthDay,
      birthYear,
    );

    const activeRetrograde = await astrologyService.planetaryRetrograde(
      getTimezoneOffset(userTimezone),
    );

    const destiny = numerologyService.calculateDestiny(fullName);
    const soulUrge = numerologyService.calculateSoulUrge(fullName);
    const personality = numerologyService.calculatePersonality(fullName);
    const maturity = numerologyService.calculateMaturity(lifePath, destiny);
    const balance = numerologyService.calculateBalance(fullName);

    const data = {
      life_path: lifePath,
      destiny,
      soul_urge: soulUrge,
      personality,
      maturity,
      balance,
      active_retrograde: activeRetrograde.planet,
    };

    return res.status(200).json({ data });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

const personalNumberInterpretation = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });
    if (!userDetail) throw new HttpError("User not found.", 404);

    const userTimezone = userDetail.birth_place.timezone;
    const DATE_TODAY = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");
    const interpretationDepth = getSubscriptionDepth(userDetail);

    const cachedInterpretation = await NumberInterpretation.findOne({
      user_id: userId,
      date: DATE_TODAY,
    })
      .select("title description tags subscription_tier -_id")
      .lean();

    if (cachedInterpretation?.subscription_tier === interpretationDepth) {
      return res.status(200).json({ data: cachedInterpretation, cached: true });
    }

    const currentYear = DateTime.now().setZone(userTimezone).year;

    const personalYearNumber = calculatePersonalYearNumber(
      userDetail.birth_date,
      currentYear,
    );

    const personalNumber = calculatePersonalDayNumber(
      userDetail.birth_date,
      personalYearNumber,
    );

    const interpretation = await groqService.interpretPersonalNumberCalculation(
      personalNumber,
      interpretationDepth,
    );

    await NumberInterpretation.findOneAndUpdate(
      {
        user_id: userId,
        date: DateTime.now().setZone(userTimezone).toFormat("yyyy-MM-dd"),
      },
      {
        user_id: userId,
        date: DateTime.now().setZone(userTimezone).toFormat("yyyy-MM-dd"),
        title: interpretation.title,
        description: interpretation.description,
        tags: interpretation.tags,
        subscription_tier: interpretationDepth,
      },
      { upsert: true },
    );

    return res.status(200).json({ data: interpretation, cached: false });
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
  getDailyAffirmation,
  calculateNumerology,
  personalNumberInterpretation,
};
