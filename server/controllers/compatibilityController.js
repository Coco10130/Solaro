const SavedMatch = require("../models/savedMatchModel");
const tokenDecode = require("../helpers/tokenDecoder");
const HttpError = require("../utils/httpError");
const astroService = require("../services/astroService");
const groqService = require("../services/groqService");
const {
  cacheCompatibilityResult,
  getCachedCompatibility,
  deleteCachedCompatibility,
} = require("../services/compatibilityCache");

const manualCompatibilityCheck = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    // const parsedData = JSON.parse(req.body.data);
    // console.log(parsedData);
    // const { personA, personB } = req.body;
    const personA = JSON.parse(req.body.personA);
    const personB = JSON.parse(req.body.personB);
    const personAImage = req.files.personAImage?.[0];
    const personBImage = req.files.personBImage?.[0];

    if (!personA || !personB) {
      throw new HttpError("personA and personB data are required", 400);
    }

    const compatibilityCalculations =
      await astroService.compatibilityCalculations(personA, personB);

    if (!compatibilityCalculations)
      throw new HttpError("Missing compatibility calculations", 404);

    const interpretedCompatibility =
      await groqService.interpretCompatibilityCalculation(
        compatibilityCalculations
      );

    const cachedResultId = await cacheCompatibilityResult(
      userId,
      interpretedCompatibility
    );

    return res
      .status(200)
      .json({ data: interpretedCompatibility, cachedResultId });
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
      summary: cached.summary,
      scores: cached.scores,
      key_highlights: cached.key_highlights,
      cosmic_tip: cached.cosmic_tip,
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
