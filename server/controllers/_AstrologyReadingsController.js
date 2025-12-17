const UserDetails = require("../models/_UserDetails");
const Goals = require("../models/_GoalsModel");
const astrologyService = require("../services/astroService");
const geminiService = require("../services/geminiService");
const HttpError = require("../utils/httpError");
const tokenDecode = require("../helpers/_tokenDecoder");
const getTimezoneOffset = require("../helpers/_GetTimezoneOffset");
const formatCosmicTips = require("../utils/formatCosmicTips");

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
      current: planetaryHours.current,
      upcoming: planetaryHours.upcoming,
    };

    return res.status(200).json({ data: response });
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

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;

    const elementalBalance = await astrologyService.elementalBalance(
      userDetail.birth_date,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone)
    );

    const response = {
      ascendant: elementalBalance.ascendant,
      insight: elementalBalance.insight,
      elements: elementalBalance.elements,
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

    if (!timezone) throw new HttpError("Timezone is required", 400);

    const userDetails = await UserDetails.findOne({
      user_id: userId,
    });

    if (!userDetails) throw new HttpError("User not found", 404);

    const goals = await Goals.findOne({
      user_id: userId,
    });

    if (!goals) throw new HttpError("Goals not found", 404);

    const cosmicData = await astrologyService.cosmicSignals(timezone);

    if (!cosmicData || typeof cosmicData !== "object") {
      throw new HttpError("Cosmic data is required", 400);
    }

    const response = await geminiService.generateCosmicTips(
      cosmicData,
      goals.interests
    );

    const formattedResponse = formatCosmicTips(response);

    return res.status(200).json({ data: formattedResponse });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  getNatalSummary,
  getPlanetaryHours,
  getElementalBalance,
  getCosmicTips,
};
