const axios = require("axios");
const HttpError = require("../utils/httpErrorUtil");
const crypto = require("crypto");

const MAP_BOX_URL = process.env.MAP_BOX_BASE_URL;

async function searchMapBox(query) {
  const sessionToken = crypto.randomUUID();

  const suggestRes = await axios.get(`${MAP_BOX_URL}/suggest`, {
    params: {
      q: query,
      limit: 5,
      session_token: sessionToken,
      access_token: process.env.MAP_BOX_ACCESS_TOKEN,
    },
  });

  const suggestions = suggestRes.data?.suggestions;

  if (!suggestions || !suggestions.length) {
    throw new HttpError("Location not found", 404);
  }

  const results = await Promise.all(
    suggestions.map(async (s) => {
      const retrieveRes = await axios.get(
        `${MAP_BOX_URL}/retrieve/${s.mapbox_id}`,
        {
          params: {
            session_token: sessionToken,
            access_token: process.env.MAP_BOX_ACCESS_TOKEN,
          },
        },
      );

      const feature = retrieveRes.data?.features?.[0];

      if (!feature || !feature.geometry) return null;

      const [lon, lat] = feature.geometry.coordinates;

      return {
        name: feature.properties.name || s.name,
        place_name:
          feature.properties.full_address || feature.properties.name || s.name,
        lat,
        lon,
        place_type: feature.properties.feature_type || s.feature_type,
      };
    }),
  );

  return results.filter(Boolean);
}

module.exports = searchMapBox;
