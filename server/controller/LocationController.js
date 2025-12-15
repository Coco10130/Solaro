const Location = required("../models/LocationModel.js");
const withTransaction = require("../utils/WithTransaction");
const HttpError = require("../utils/HttpError");
const normalizeLocation = require("../utils/normalize");

const searchLocation = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const { location } = req.params;

      const normalizedLocation = normalizeLocation(location);
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};
