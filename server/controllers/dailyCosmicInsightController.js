const groqService = require("../services/groqService");
const UserDetails = require("../models/userDetailsModel");
const Goals = require("../models/goalsModel");
const DailyChallenge = require("../models/dailyChallengeModel");
const DailyCosmicInsight = require("../models/dailyCosmicInsightModel");
const HttpError = require("../utils/httpErrorUtil");
const AstrologyService = require("../services/astroService");
const GroqService = require("../services/groqService");
const tokenDecode = require("../helpers/tokenDecoderHelper.js");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const deriveChallengeSignals = require("../utils/deriveChallengesUtil");
const { DateTime } = require("luxon");

const getSubscriptionDepth = (userDetails) => {
  const subscriptionTier = userDetails.subscription_tier || "";
  const subscriptionStatus = userDetails.subscription_status || "";

  if (subscriptionTier === "premium" && subscriptionStatus === "active") {
    return "premium";
  }

  return "free";
};

const getDailyCosmicInsight = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    const userGoals = await Goals.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User not found.", 404);

    const userTimezone = userDetails.birth_place.timezone;
    const dateToday = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");
    const insightDepth = getSubscriptionDepth(userDetails);

    const cachedInsight = await DailyCosmicInsight.findOne({
      user_id: userId,
      date: dateToday,
    })
      .select("title message date subscription_tier -_id")
      .lean();

    if (cachedInsight?.subscription_tier === insightDepth) {
      const { title, message, date } = cachedInsight;
      return res.status(200).json({ data: { title, message, date } });
    }

    const cosmicSignals = await AstrologyService.cosmicSignals(userTimezone);

    const insight = await groqService.generateDailyCosmicInsight(
      cosmicSignals,
      userGoals?.interests || [],
      insightDepth,
    );

    await DailyCosmicInsight.findOneAndUpdate(
      { user_id: userId, date: dateToday },
      {
        user_id: userId,
        date: dateToday,
        title: insight.title,
        message: insight.message,
        subscription_tier: insightDepth,
      },
      { upsert: true },
    );

    return res.status(200).json({
      data: insight,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

// const getCustomDailyCosmicInsight = async (req, res) => {
//   try {
//     const { cosmicSignals, userProfile } = req.body;

//     const signals = cosmicSignals || (await AstrologyService.cosmicSignals());

//     const insight = await groqService.generateDailyCosmicInsight(
//       signals,
//       userProfile || null,
//     );

//     return res.status(200).json({
//       success: true,
//       data: insight,
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({
//       serverError: error.message,
//     });
//   }
// };

const getDailyChallenges = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    const userGoals = await Goals.findOne({ user_id: userId }).lean();

    if (!userDetails || !userGoals) throw new HttpError("User not found.", 404);

    const userTimezone = userDetails.birth_place.timezone;
    const userBirthDate = new Date(userDetails.birth_date);
    const userInterests = userGoals.interests;
    const dateToday = DateTime.now()
      .setZone(userTimezone)
      .toFormat("yyyy-MM-dd");
    const challengeDepth = getSubscriptionDepth(userDetails);

    const cachedChallenge = await DailyChallenge.findOne({
      user_id: userId,
      date: dateToday,
    })
      .select("challenge subscription_tier -_id")
      .lean();

    if (cachedChallenge?.subscription_tier === challengeDepth) {
      return res.status(200).json({ data: cachedChallenge.challenge });
    }

    const astroData = await AstrologyService.getDailyAstrology({
      birthDate: userBirthDate,
      tz: getTimezoneOffset(userTimezone),
    });

    const deprivedSignals = deriveChallengeSignals(astroData);

    const interpretedChallenge = await GroqService.generateDailyChallenge(
      deprivedSignals,
      userInterests,
      challengeDepth,
    );

    await DailyChallenge.findOneAndUpdate(
      { user_id: userId, date: dateToday },
      {
        user_id: userId,
        date: dateToday,
        challenge: interpretedChallenge.challenge,
        subscription_tier: challengeDepth,
      },
      { upsert: true },
    );

    return res.status(200).json({ data: interpretedChallenge.challenge });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

module.exports = {
  getDailyCosmicInsight,
  // getCustomDailyCosmicInsight,
  getDailyChallenges,
};
