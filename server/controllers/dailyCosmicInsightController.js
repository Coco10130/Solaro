const groqService = require("../services/groqService");
const UserDetails = require("../models/userDetailsModel");
const Goals = require("../models/goalsModel");
const HttpError = require("../utils/httpErrorUtil");
const AstrologyService = require("../services/astroService");
const GroqService = require("../services/groqService");
const tokenDecode = require("../helpers/tokenDecoderHelper.js");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const deriveChallengeSignals = require("../utils/deriveChallengesUtil");

const getDailyCosmicInsight = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    const userGoals = await Goals.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User not found.", 404);

    const userTimezone = userDetails.birth_place.timezone;

    const cosmicSignals = await AstrologyService.cosmicSignals(userTimezone);

    const insight = await groqService.generateDailyCosmicInsight(
      cosmicSignals,
      userGoals.interests,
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

    const astroData = await AstrologyService.getDailyAstrology({
      birthDate: userBirthDate,
      tz: getTimezoneOffset(userTimezone),
    });

    const deprivedSignals = deriveChallengeSignals(astroData);

    const interpretedChallenge = await GroqService.generateDailyChallenge(
      deprivedSignals,
      userInterests,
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
