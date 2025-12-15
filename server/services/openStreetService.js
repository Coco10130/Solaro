const axios = require("axios");
const HttpError = require("../utils/HttpError");

async function searchLocations(input) {
  const res = axios.get(`${process.env.OPEN_STREET_URL}/search`, {
    params: {
      q: input,
      format: "json",
      limit: 5,
    },
    headers: {
      "User-Agent": "Solaro-Dev (contact: johnric.tnpr@gmail.com",
      Referer: `${process.env.SERVER_URL}`,
    },
  });

  if (!(await res).data.length) {
    throw new HttpError("Location not found", 404);
  }

  return res.data.map((item) => ({
    place_name: item.display_name,
    query: item.display_name.toLowerCase(),
    lat: Number(item.lat),
    lon: Number(item.lon),
    place_type: item.type || item.class,
  }));
}

module.exports = searchLocations;
