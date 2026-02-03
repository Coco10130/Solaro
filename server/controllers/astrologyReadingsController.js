const UserDetails = require("../models/userDetailsModel");
const Goals = require("../models/goalsModel");
const CosmicTips = require("../models/cosmicTipsModel");
const DailyGuidance = require("../models/dailyGuidanceModel");
const ElementalTips = require("../models/elementalTipsModel");

const astrologyService = require("../services/astroService");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const formatCosmicTips = require("../utils/formatCosmicTips");
const groupInterests = require("../utils/interestGrouping");
const { DateTime } = require("luxon");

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
      getTimezoneOffset(userBirthPlace.timezone),
    );

    const response = {
      data: planetaryHours.hours,
    };

    return res.status(200).json(response);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  getPlanetaryHours,
};
