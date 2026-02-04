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
const formatAscendantAndHouses = require("../helpers/formatAscendantsAndHousesHelper");
const decimalToDms = require("../helpers/decimalToDmsHelper");
const formatCosmicTips = require("../utils/formatCosmicTips");
const groupInterests = require("../utils/interestGrouping");
const { DateTime } = require("luxon");

const getAspectsAndPoints = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = getTimezoneOffset(userBirthPlace.timezone);

    const astroData = astrologyService.aspectsAndPoints(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      userTimezone,
    );

    return res.status(200).json({ data: astroData });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

module.export = { getAspectsAndPoints };
