const SavedMatch = require("../models/savedMatchModel");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const HttpError = require("../utils/httpErrorUtil");
const astroService = require("../services/astroService");
const groqService = require("../services/groqService");
const {
  cacheCompatibilityResult,
  getCachedCompatibility,
  deleteCachedCompatibility,
} = require("../services/compatibilityCache");
const { uploadImage } = require("../helpers/cloudinaryUploaderHelper");

const manualCompatibilityCheck = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const personA = JSON.parse(req.body.personA);
    const personB = JSON.parse(req.body.personB);
    const personAImage = req.files.personAImage?.[0];
    const personBImage = req.files.personBImage?.[0];

    if (!personA || !personB) {
      throw new HttpError("personA and personB data are required", 400);
    }

    if (!personAImage) throw new HttpError("Person A Image is required", 400);
    if (!personBImage) throw new HttpError("Person B Image is required", 400);

    const compatibilityCalculations =
      await astroService.compatibilityCalculations(personA, personB);

    if (!compatibilityCalculations)
      throw new HttpError("Missing compatibility calculations", 404);

    const interpretedCompatibility =
      await groqService.interpretCompatibilityCalculation(
        compatibilityCalculations,
      );

    const personAUploadResult = await uploadImage(
      personAImage.buffer,
      "images",
    );

    const personBUploadResult = await uploadImage(
      personBImage.buffer,
      "images",
    );

    const result = {
      compatibility_data: interpretedCompatibility,
      personA: {
        name: personA.name,
        image: personAUploadResult.url,
        public_id: personAUploadResult.public_id,
      },
      personB: {
        name: personB.name,
        image: personBUploadResult.url,
        public_id: personBUploadResult.public_id,
      },
    };

    const cachedResultId = await cacheCompatibilityResult(userId, result);

    return res.status(200).json({ data: result, cachedResultId });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

const saveCompatibilityResult = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { cachedResultId } = req.body;

    const cached = await getCachedCompatibility(userId, cachedResultId);

    if (!cached) {
      return res
        .status(404)
        .json({ errorMessage: "Compatibility result not found" });
    }

    await SavedMatch.create({
      user_id: userId,
      summary: cached.compatibility_data.summary,
      scores: cached.compatibility_data.scores,
      key_highlights: cached.compatibility_data.key_highlights,
      cosmic_tip: cached.compatibility_data.cosmic_tip,
      personA: cached.personA,
      personB: cached.personB,
    });

    await deleteCachedCompatibility(userId, cachedResultId);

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

module.exports = {
  manualCompatibilityCheck,
  saveCompatibilityResult,
  getSavedCompatibility,
};
