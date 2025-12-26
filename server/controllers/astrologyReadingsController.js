const UserDetails = require("../models/userDetails");
const Goals = require("../models/goalsModel");
const CosmicTips = require("../models/cosmicTipsModel");
const DailyGuidance = require("../models/dailyGuidanceModel");
const ElementalTips = require("../models/elementalTipsModel");

const astrologyService = require("../services/astroService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpError");
const tokenDecode = require("../helpers/tokenDecoder");
const getTimezoneOffset = require("../helpers/getTimezoneOffset");
const formatCosmicTips = require("../utils/formatCosmicTips");
const groupInterests = require("../utils/interestGrouping");
const { DateTime } = require("luxon");

const getNatalSummary = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;

    const natalSummary = await astrologyService.natalSummary(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone)
    );

    return res.status(200).json({ data: natalSummary.natal_summary });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getPlanetaryHours = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;

    const planetaryHours = await astrologyService.planetaryHours(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone)
    );

    const response = {
      data: planetaryHours.hours,
    };

    return res.status(200).json(response);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getElementalBalance = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { timezone } = req.body;

    if (!timezone) throw new HttpError("Timezone is required", 400);

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;

    const localDate = DateTime.now().setZone(timezone).toISODate();

    const cachedTips = await ElementalTips.findOne({
      user_id: userId,
      local_date: localDate,
    });

    const elementalBalance = await astrologyService.elementalBalance(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone)
    );

    let tips;

    if (cachedTips) {
      tips = cachedTips.tips;
    } else {
      const elementalTips = await astrologyService.elementalTips(
        userDetail.birth_date,
        userBirthPlace.lon,
        userBirthPlace.lat,
        getTimezoneOffset(userBirthPlace.timezone)
      );

      const elementalTipsResponse = await groqService.generateBalanceTips(
        elementalTips
      );

      await ElementalTips.create({
        user_id: userId,
        local_date: localDate,
        tips: elementalTipsResponse,
      });

      tips = elementalTipsResponse;
    }

    const response = {
      ascendant: elementalBalance.ascendant,
      insight: elementalBalance.insight,
      elements: elementalBalance.elements,
      tips,
    };

    return res.status(200).json({ data: response });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getCosmicTips = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { timezone } = req.body;

    console.log("Timezone received:", timezone);

    if (!timezone) throw new HttpError("Timezone is required", 400);

    const userDetails = await UserDetails.findOne({
      user_id: userId,
    });

    if (!userDetails) throw new HttpError("User not found", 404);

    const goals = await Goals.findOne({
      user_id: userId,
    });
    if (!goals) throw new HttpError("Goals not found", 404);

    const localDate = DateTime.now().setZone(timezone).toISODate();
    if (!localDate) throw new HttpError("Invalid timezone", 400);

    const cached = await CosmicTips.findOne({
      user_id: userId,
      local_date: localDate,
    }).lean();
    if (cached?.tips?.length) {
      return res
        .status(200)
        .json({ cached: true, local_date: localDate, data: cached.tips });
    }

    const groupedInterest = groupInterests(goals.interests);

    const geminiResponse = await groqService.generateCosmicTips(
      groupedInterest
    );

    const tipsToSave = formatCosmicTips(geminiResponse);

    const saved = await CosmicTips.findOneAndUpdate(
      { user_id: userId, local_date: localDate },
      { $set: { tips: tipsToSave } },
      { upsert: true, new: true }
    ).lean();

    return res
      .status(200)
      .json({ cached: false, local_date: localDate, data: saved.tips });
  } catch (error) {
    if (error?.code === 11000) {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;
      const { timezone } = req.body;
      const localDate = DateTime.now().setZone(timezone).toISODate();

      const cached = await CosmicTips.findOne({
        user_id: userId,
        local_date: localDate,
      }).lean();
      if (cached?.tips?.length) {
        return res
          .status(200)
          .json({ cached: true, local_date: localDate, data: cached.tips });
      }
    }

    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getDailyGuidance = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { timezone } = req.body;

    const userGoals = await Goals.findOne({ user_id: userId }).lean();

    if (!userGoals) throw new HttpError("User not found", 404);

    const userInterests = userGoals.interests;

    const localDate = DateTime.now().setZone(timezone).toISODate();

    const cached = await DailyGuidance.findOne({
      user_id: userId,
      local_date: localDate,
    }).lean();

    if (cached) {
      return res.status(200).json({
        cached: true,
        data: cached.guidance,
      });
    }

    const rawDailyGuidance = await astrologyService.dailyGuidance(
      localDate,
      timezone
    );

    const interpretedDailyGuidance = await groqService.generateDailyGuidance(
      userInterests,
      rawDailyGuidance
    );

    await DailyGuidance.create({
      user_id: userId,
      local_date: localDate,
      guidance: interpretedDailyGuidance.guidance,
    });

    return res.status(200).json({
      cached: false,
      data: interpretedDailyGuidance.guidance,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getLunarEvents = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { timezone } = req.body;

    const localDate = DateTime.now().setZone(timezone).toISODate();

    const rawLunarEvents = await astrologyService.lunarEvents(localDate);

    return res.status(200).json({
      cached: false,
      data: rawLunarEvents,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getPersonalizedDailyCosmicInsight = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { timezone } = req.body;

    const [userDetails, userGoals, cosmicSignals] = await Promise.all([
      UserDetails.findOne({ user_id: userId }),
      Goals.findOne({ user_id: userId }),
      astrologyService.cosmicSignals(timezone),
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

module.exports = {
  getNatalSummary,
  getPlanetaryHours,
  getElementalBalance,
  getCosmicTips,
  getDailyGuidance,
  getLunarEvents,
  getPersonalizedDailyCosmicInsight,
};
