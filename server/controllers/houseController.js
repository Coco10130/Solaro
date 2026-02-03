const UserDetails = require("../models/userDetailsModel");
const Affirmation = require("../models/affirmationModel");
const NumberInterpretation = require("../models/numberInterpretationModel");
const User = require("../models/userModel");
const Horoscope = require("../models/horoscopeModel");
const HttpError = require("../utils/httpErrorUtil");
const astrologyService = require("../services/astroService");
const groqService = require("../services/groqService");
const AffirmationService = require("../services/affirmationService");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const calculatePersonalYearNumber = require("../helpers/calculatePersonalYearNumberHelper");
const calculatePersonalDayNumber = require("../helpers/calculatePersonalNumberHelper");
const personalYearMeanings = require("../constants/personalNumberMeaning");
const {
  NumerologyCalculator,
} = require("../services/numerologyCalculatorService");
const { DateTime } = require("luxon");

const userHousePlacements = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    if (!userDetails) throw new HttpError("User not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = userBirthPlace.timezone;

    const natalChartData = await astrologyService.natalChart(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      getTimezoneOffset(userTimezone),
    );
    const { houses } = natalChartData;

    const housePlacements = Object.entries(houses).map(([num, data]) => ({
      number: Number(num),
      roman: data.roman,
      name: data.name,
      theme: data.theme,
      sign: data.sign,
      planets: data.planets,
    }));

    return res.status(200).json({ data: housePlacements });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = { userHousePlacements };
