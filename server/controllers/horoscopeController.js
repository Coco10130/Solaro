const UserDetails = require("../models/userDetails");
const astrologyService = require("../services/astroService");
// const geminiService = require("../services/geminiService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpError");
const tokenDecode = require("../helpers/tokenDecoder");
const getTimezoneOffset = require("../helpers/getTimezoneOffset");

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

    const normalizedSign = userDetail.zodiacSign.toLowerCase().trim();

    if (!VALID_SIGNS.includes(normalizedSign)) {
      throw new HttpError(
        `Invalid zodiac sign. Must be one of: ${VALID_SIGNS.join(", ")}`,
        400,
      );
    }

    const userBirthPlace = userDetail.birth_place;

    const astroData = await astrologyService.getDailyAstrology({
      tz: getTimezoneOffset(userBirthPlace.timezone),
    });

    if (!astroData || typeof astroData !== "object") {
      throw new HttpError("Astrological data is required", 400);
    }

    const result = await groqService.generateHoroscope(
      normalizedSign,
      astroData,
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
