const tokenDecode = require("../helpers/tokenDecoder");
const HttpError = require("../utils/httpError");
const astroService = require("../services/astroService");
const groqService = require("../services/groqService");

const manualCompatibilityCheck = async (req, res) => {
  try {
    const { personA, personB } = req.body;

    if (!personA || !personB) {
      throw new HttpError("personA and personB are required", 400);
    }

    const compatibilityCalculations =
      await astroService.compatibilityCalculations(personA, personB);

    if (!compatibilityCalculations)
      throw new HttpError("Missing compatibility calculations", 404);

    const interpretedCompatibility =
      await groqService.interpretCompatibilityCalculation(
        compatibilityCalculations
      );

    return res.status(200).json({ data: interpretedCompatibility });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  manualCompatibilityCheck,
};
