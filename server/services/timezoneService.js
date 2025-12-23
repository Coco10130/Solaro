const axios = require("axios");

const TIMEZONE_URL = process.env.TIMEZONE_URL;
const TIMEZONE_API_KEY = process.env.TIMEZONE_API_KEY;

if (!TIMEZONE_URL) throw new Error("Missing timezone url");
if (!TIMEZONE_API_KEY) throw new Error("Missing timezone api key");

class TimezoneService {
  async getTimezone(lon, lat) {
    const response = await axios.get(`${TIMEZONE_URL}`, {
      params: {
        lat: lat,
        lng: lon,
        key: TIMEZONE_API_KEY,
        format: "json",
        by: "position",
      },
    });

    return response;
  }
}

module.exports = new TimezoneService();
