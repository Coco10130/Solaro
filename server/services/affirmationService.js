const axios = require("axios");
const HttpError = require("../utils/httpErrorUtil");

const AFFIRMATION_URL = process.env.AFFIRMATION_API_URL;
if (!AFFIRMATION_URL) throw new HttpError("Missing affirmation url", 404);

class AffirmationService {
  async getDailyAffirmation() {
    try {
      const response = await axios.get(AFFIRMATION_URL);

      return response.data;
    } catch (error) {
      throw new HttpError("Failed to fetch affirmation", 500);
    }
  }
}

module.exports = new AffirmationService();
