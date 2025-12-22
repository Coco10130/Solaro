const HttpError = require("../utils/httpError");
const normalizeLocation = require("../utils/normalize");
const locationService = require("../services/locationService");

const searchLocationOpenStreet = async (req, res) => {
  try {
    const { q } = req.query;

    if (!q)
      return res.status(400).json({ errorMessage: "Location is required" });

    const normalizedLocation = normalizeLocation(q);
    const results = await locationService.getLocationOpenStreet(
      normalizedLocation
    );

    return res.status(200).json({ data: results });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const searchLocationMapBox = async (req, res) => {
  try {
    const { q } = req.query;
    if (!q)
      return res.status(400).json({ errorMessage: "Location is required" });

    const normalizedLocation = normalizeLocation(q);
    const results = await locationService.getLocationMapBox(normalizedLocation);

    return res.status(200).json({ data: results });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = { searchLocationOpenStreet, searchLocationMapBox };
