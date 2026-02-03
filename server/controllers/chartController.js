const groqService = require("../services/groqService");
const UserDetails = require("../models/userDetailsModel");
const Goals = require("../models/goalsModel");
const HttpError = require("../utils/httpErrorUtil");
const AstrologyService = require("../services/astroService");
const GroqService = require("../services/groqService");
const tokenDecode = require("../helpers/tokenDecoderHelper.js");
const getTimezoneOffset = require("../helpers/getTimezoneOffsetHelper");
const deriveChallengeSignals = require("../utils/deriveChallengesUtil");

const getNatalChart = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = userBirthPlace.timezone;

    const natalChartData = await AstrologyService.natalChart(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      getTimezoneOffset(userTimezone),
    );
    const { big_three, houses, aspects, elements, planets } = natalChartData;

    const chartPositions = {
      sun_lon: planets.sun.lon,
      moon_lon: planets.moon.lon,
      ascendant_lon: big_three.ascendant.lon,
      house_cusps: Object.fromEntries(
        Object.entries(houses).map(([num, data]) => [num, data.cusp_lon]),
      ),
      aspects: aspects.map(({ between, aspect }) => ({
        between,
        aspect,
        from_lon: planets[between[0]].lon,
        to_lon: planets[between[1]].lon,
      })),
    };

    const label = {
      sun_sign: big_three.sun.sign,
      dominant_element: elements.dominant,
    };

    const bigThree = {
      sun: big_three.sun.sign,
      moon: big_three.moon.sign,
      rising: big_three.ascendant.sign,
    };

    const housePlacements = Object.entries(houses).map(([num, data]) => ({
      number: Number(num),
      roman: data.roman,
      name: data.name,
      theme: data.theme,
      sign: data.sign,
      planets: data.planets,
    }));

    const elementalBalance = elements.percentages;

    return res.status(200).json({
      data: {
        chart: chartPositions,
        label,
        big_three: bigThree,
      },
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

const getElementalBalance = async (req, res) => {
  try {
    const userId = req.user._id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();

    if (!userDetails) throw new HttpError("User details not found.", 404);

    const userBirthDate = userDetails.birth_date;
    const userBirthPlace = userDetails.birth_place;
    const userTimezone = userBirthPlace.timezone;

    const natalChartData = await AstrologyService.natalChart(
      userBirthDate,
      userBirthPlace.lat,
      userBirthPlace.lon,
      getTimezoneOffset(userTimezone),
    );
    const { big_three, houses, aspects, elements, planets } = natalChartData;

    const elementalBalance = elements.percentages;

    return res.status(200).json({ data: elementalBalance });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({
      serverError: error.message,
    });
  }
};

module.exports = { getNatalChart, getElementalBalance };
