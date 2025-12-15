const axios = require("axios");
const HttpError = require("../utils/HttpError");

// this is from sub-server (python) url
const ASTRO_URL = process.env.ASTRO_URL;

if (!ASTRO_URL) throw new HttpError("Missing astro url", 404);

class PythonAstrologyService {
  async getDailyAstrology({ date = new Date(), tz = 0 }) {
    console.log(tz);
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();

    const response = await axios.get(`${ASTRO_URL}/daily-astrology`, {
      params: { year, month, day, tz },
      timeout: 5000,
    });

    return response.data;
  }
}

module.exports = new PythonAstrologyService();
