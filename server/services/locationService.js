const Location = require("../models/locationModel");
const searchMapBox = require("./mapboxService");
const searchLocations = require("./openStreetService");
const timezoneService = require("./timezoneService");

class LocationService {
  async searchOpenStreet(query) {
    const normalizedQuery = query.toLowerCase().trim();

    const rawResults = await searchLocations(normalizedQuery);

    const enriched = await Promise.all(
      rawResults.map(async (r, index) => {
        let timezone = null;

        if (index === 0) {
          const tz = await timezoneService.getTimezone(r.lon, r.lat);
          timezone = tz.data.zoneName;
        }

        return {
          name: r.name || r.place_name,
          lat: r.lat,
          lon: r.lon,
          timezone,
          place_name: r.place_name,
          place_type: r.place_type,
          source: "nominatim",
        };
      })
    );

    const ops = enriched.map((doc) => ({
      updateOne: {
        filter: {
          name: doc.name,
          lat: doc.lat,
          lon: doc.lon,
          source: doc.source,
        },
        update: { $set: doc },
        upsert: true,
      },
    }));

    if (ops.length) {
      await Location.bulkWrite(ops, { ordered: false });
    }

    return enriched;
  }

  async searchMapBox(query) {
    const normalizedQuery = query.toLowerCase().trim();

    const rawResults = await searchMapBox(normalizedQuery);

    const enriched = await Promise.all(
      rawResults.map(async (r, index) => {
        let timezone = null;

        if (index === 0) {
          const tz = await timezoneService.getTimezone(r.lon, r.lat);
          timezone = tz.data.zoneName;
        }

        return {
          name: r.name || r.place_name,
          lat: r.lat,
          lon: r.lon,
          timezone,
          place_name: r.place_name,
          place_type: r.place_type,
          source: "mapbox",
        };
      })
    );

    const ops = enriched.map((doc) => ({
      updateOne: {
        filter: {
          name: doc.name,
          lat: doc.lat,
          lon: doc.lon,
          source: doc.source,
        },
        update: { $set: doc },
        upsert: true,
      },
    }));

    if (ops.length) {
      await Location.bulkWrite(ops, { ordered: false });
    }

    return enriched;
  }
}

module.exports = new LocationService();
