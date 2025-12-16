const UserDetails = require("../models/UserDetails");
const pythonAstrologyService = require("../services/astroService");
const geminiService = require("../services/geminiService");
const HttpError = require("../utils/HttpError");
const tokenDecode = require("../helpers/TokenDecoder");
const getTimezoneOffset = require("../helpers/GetTimezoneOffset");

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

    const userDetails = await UserDetails.findOne({ user_id: userId });
    if (!userDetails) throw new HttpError("User not found.", 404);

    const normalizedSign = userDetails.zodiacSign.toLowerCase().trim();
    // const normalizedSign = "libra";

    if (!VALID_SIGNS.includes(normalizedSign)) {
      throw new HttpError(
        `Invalid zodiac sign. Must be one of: ${VALID_SIGNS.join(", ")}`,
        400
      );
    }

    const astroData = await pythonAstrologyService.getDailyAstrology({
      tz: getTimezoneOffset("Asia/Manila"),
    });

    if (!astroData || typeof astroData !== "object") {
      throw new HttpError("Astrological data is required", 400);
    }

    const result = await geminiService.generateHoroscope(
      normalizedSign,
      astroData
    );

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  generateHoroscope,
};
