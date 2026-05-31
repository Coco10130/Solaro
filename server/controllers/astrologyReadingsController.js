const UserDetails = require("../models/userDetailsModel");
const astrologyService = require("../services/astroService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const formatAscendantAndHouses = require("../helpers/formatAscendantsAndHousesHelper");
const { DateTime } = require("luxon");

const getPlanetPositions = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetail = await UserDetails.findOne({ user_id: userId });

    if (!userDetail) throw new HttpError("User not found", 404);

    const userBirthPlace = userDetail.birth_place;
    const userBirthDate = userDetail.birth_date;

    const planetaryHours = await astrologyService.planetaryHours(
      userBirthDate,
      userBirthPlace.lon,
      userBirthPlace.lat,
      getTimezoneOffset(userBirthPlace.timezone),
    );

    const response = {
      data: planetaryHours,
    };

    return res.status(200).json(response);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getAscendantsAndHouses = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthPlace = userDetails.birth_place;
    const userTimezone = userBirthPlace.timezone;
    const userBirthDate = userDetails.birth_date;

    const astroData = await astrologyService.natalChart(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      getTimezoneOffset(userTimezone),
    );

    const formattedAscendantsAndHouse = formatAscendantAndHouses(astroData);

    return res.status(200).json({ data: formattedAscendantsAndHouse });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getAspectsAndPoints = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthPlace = userDetails.birth_place;
    const userTimezone = getTimezoneOffset(userBirthPlace.timezone);
    const userBirthDate = userDetails.birth_date;

    const astroData = await astrologyService.aspectsAndPoints(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      userTimezone,
    );

    const data = {
      aspects: astroData.aspects,
      calculated_points: astroData.calculated_points,
    };

    return res.status(200).json({ data });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

const getUserTransits = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = getTimezoneOffset(userBirthPlace.timezone);

    const astroData = await astrologyService.transits(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      userTimezone,
    );

    return res.status(200).json({ data: astroData.transits });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getPlanetReadings = async (req, res) => {
  try {
    const userId = req.user._id;

    const { planet } = req.params;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = getTimezoneOffset(userBirthPlace.timezone);

    const astroData = await astrologyService.natalPlanet(
      userBirthDate,
      userBirthPlace.lon,
      userBirthPlace.lat,
      userTimezone,
      planet,
    );

    const interpretation = await groqService.interpretNatalPlanet(
      astroData.position,
    );

    return res.status(200).json({ data: interpretation });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  getPlanetPositions,
  getAscendantsAndHouses,
  getAspectsAndPoints,
  getUserTransits,
  getPlanetReadings,
};
