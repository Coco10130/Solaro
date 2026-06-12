const SavedMatch = require("../models/savedMatchModel");
const MatchHistory = require("../models/matchHistoryModel");
const User = require("../models/userModel");
const UserDetails = require("../models/userDetailsModel");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const HttpError = require("../utils/httpErrorUtil");
const astroService = require("../services/astroService");
const groqService = require("../services/groqService");
const { uploadImage } = require("../helpers/cloudinaryUploaderHelper");
const {
  findBestMatch,
  findWorstMatch,
} = require("../helpers/compatibilityHelper");
const {
  buildZodiacPairing,
  getZodiacSignFromBirthDate,
  normalizeZodiacSign,
} = require("../helpers/zodiacSignHelper");
const {
  mapMatchHistoryResponse,
} = require("../helpers/matchHistoryResponseHelper");

const FREE_COMPATIBILITY_LIMIT = 3;

const manualCompatibilityCheck = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const personB = JSON.parse(req.body.personB);
    const relationshipType = req.body.relationshipType;
    const personBImage = req.files.personBImage?.[0];

    if (!personB) {
      throw new HttpError("Person B data is required", 400);
    }

    if (!personBImage) {
      throw new HttpError("Person B Image is required", 400);
    }

    const user = await User.findById(userId).lean();
    if (!user) throw new HttpError("User not found", 404);

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    if (!userDetails) throw new HttpError("User details not found", 404);

    const isFreeUser =
      userDetails.subscription_tier === "free" ||
      userDetails.subscription_status !== "active";

    if (isFreeUser) {
      const compatibilityCount = await MatchHistory.countDocuments({
        user_id: userId,
      });

      if (compatibilityCount >= FREE_COMPATIBILITY_LIMIT) {
        throw new HttpError(
          "You have reached your free compatibility check limit. Please upgrade to continue.",
          403,
        );
      }
    }

    const birthPlace = userDetails.birth_place;

    const personA = {
      name: user.full_name,
      birthDay: userDetails.birth_date.split("T")[0],
      lat: birthPlace.lat,
      lon: birthPlace.lon,
      timezone: birthPlace.timezone,
    };
    const personAZodiacSign =
      normalizeZodiacSign(userDetails.zodiac_sign) ||
      getZodiacSignFromBirthDate(personA.birthDay);
    const personBZodiacSign =
      normalizeZodiacSign(personB.zodiacSign) ||
      getZodiacSignFromBirthDate(personB.birthDay);
    const zodiacPairing = buildZodiacPairing(
      personAZodiacSign,
      personBZodiacSign,
    );

    personA.zodiacSign = personAZodiacSign;
    personB.zodiacSign = personBZodiacSign;

    const compatibilityCalculations =
      await astroService.compatibilityCalculations(
        personA,
        personB,
        relationshipType,
      );

    if (!compatibilityCalculations) {
      throw new HttpError("Missing compatibility calculations", 404);
    }

    const compatibilityContext = {
      ...compatibilityCalculations,
      summary: {
        ...(compatibilityCalculations.summary || {}),
        zodiac_pairing: zodiacPairing,
      },
      meta: {
        ...(compatibilityCalculations.meta || {}),
        personA: {
          ...(compatibilityCalculations.meta?.personA || {}),
          zodiac_sign: personAZodiacSign,
        },
        personB: {
          ...(compatibilityCalculations.meta?.personB || {}),
          zodiac_sign: personBZodiacSign,
        },
      },
    };

    const interpretedCompatibility =
      await groqService.interpretCompatibilityCalculation(
        compatibilityContext,
        relationshipType,
      );

    if (zodiacPairing) {
      interpretedCompatibility.summary = {
        ...(interpretedCompatibility.summary || {}),
        zodiac_pairing: zodiacPairing,
      };
    }

    const personBUploadResult = await uploadImage(
      personBImage.buffer,
      "images",
    );

    const saveMatchData = {
      user_id: userId,
      compatibility_data: interpretedCompatibility,
      personB: {
        name: personB.name,
        image: personBUploadResult.url,
      },
    };

    const savedMatch = await MatchHistory.create(saveMatchData);

    const populatedMatch = await MatchHistory.findById(savedMatch._id)
      .populate("user_id", "user_name user_image full_name")
      .lean();

    const responseData = {
      _id: populatedMatch._id,
      compatibility_data: populatedMatch.compatibility_data,
      personA: {
        name:
          populatedMatch.user_id.user_name || populatedMatch.user_id.full_name,
        image: populatedMatch.user_id.user_image,
      },
      personB: populatedMatch.personB,
    };

    return res.status(200).json({
      success: true,
      data: responseData,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        errorMessage: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      serverError: error.message,
    });
  }
};

const getCompatibilityHistory = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const matches = await MatchHistory.find({ user_id: userId })
      .populate("user_id", "user_name user_image full_name")
      .sort({ created_at: -1 })
      .lean();

    const responseData = matches.map(mapMatchHistoryResponse);

    return res.status(200).json({ data: responseData });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

const saveCompatibilityResult = async (req, res) => {
  try {
    const { matchId } = req.params;

    const matchHistory = await MatchHistory.findById(matchId)
      .select("-is_saved")
      .lean();

    await SavedMatch.create(matchHistory);

    await MatchHistory.findByIdAndUpdate(matchId, {
      is_saved: true,
    });

    return res.status(201).json({ message: "Compatibility result saved" });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

const getSavedCompatibility = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const savedMatches = await SavedMatch.find({ user_id: userId }).lean();

    return res.status(200).json({ data: savedMatches });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

const getCompatibilityInsights = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const savedMatches = await SavedMatch.find({ user_id: userId })
      .select("compatibility_data.summary")
      .lean();

    if (!savedMatches || savedMatches.length === 0) {
      return res.status(200).json({
        data: {
          best_match: null,
          avoid: null,
          total_matches: 0,
        },
      });
    }

    const bestMatch = findBestMatch(savedMatches);
    const worstMatch = findWorstMatch(savedMatches);

    const responseData = {
      best_match: bestMatch
        ? {
            life_path_number: bestMatch.numbers,
            description: bestMatch.description,
          }
        : null,
      avoid: worstMatch
        ? {
            life_path_number: worstMatch.number,
            description: worstMatch.description,
          }
        : null,
      total_matches: savedMatches.length,
    };

    return res.status(200).json({ data: responseData });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  manualCompatibilityCheck,
  getCompatibilityHistory,
  saveCompatibilityResult,
  getSavedCompatibility,
  getCompatibilityInsights,
};
