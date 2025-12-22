const Location = require("../models/locationModel");
const searchMapBox = require("./mapboxService");
const searchLocations = require("./openStreetService");
const timezoneService = require("./timezoneService");

class LocationService {
  async getLocationOpenStreet(query) {
    const normalizedQuery = query.toLowerCase().trim();

    const cached = await Location.find({ query: normalizedQuery })
      .sort({ updated_at: -1 })
      .limit(5)
      .lean();

    if (cached.length) return cached;

    const rawResults = await searchLocations(normalizedQuery);

    const enriched = await Promise.all(
      rawResults.map(async (r, index) => {
        let timezone = null;

        if (index === 0) {
          const tz = await timezoneService.getTimezone(r.lon, r.lat);
          timezone = tz.data.zoneName;
        }

        return {
          query: normalizedQuery,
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
          query: doc.query,
          lat: doc.lat,
          lon: doc.lon,
          source: doc.source,
          timezone: doc.timezone,
        },
        update: { $set: doc },
        upsert: true,
      },
    }));

    if (ops.length) await Location.bulkWrite(ops, { ordered: false });

    return enriched;
  }

  async getLocationMapBox(query) {
    const normalizedQuery = query.toLowerCase().trim();

    const cached = await Location.find({
      query: normalizedQuery,
    })
      .sort({ updated_at: -1 })
      .limit(5)
      .lean();

    if (cached.length) return cached;

    const rawResults = await searchMapBox(normalizedQuery);

    const enriched = await Promise.all(
      rawResults.map(async (r, index) => {
        let timezone = null;

        if (index === 0) {
          const tz = await timezoneService.getTimezone(r.lon, r.lat);
          timezone = tz.data.zoneName;
        }

        return {
          query: normalizedQuery,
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
          query: doc.query,
          lat: doc.lat,
          lon: doc.lon,
          source: doc.source,
          timezone: doc.timezone,
        },
        update: { $set: doc },
        upsert: true,
      },
    }));

    if (ops.length) await Location.bulkWrite(ops, { ordered: false });

    return enriched;
  }
}

module.exports = new LocationService();
