const mongoose = require("mongoose");

const LocationSchema = new mongoose.Schema(
  {
    query: {
      type: String,
      required: true,
    },

    lat: {
      type: Number,
      required: true,
    },

    lon: {
      type: Number,
      required: true,
    },

    timezone: {
      type: String,
      required: true,
    },

    place_name: {
      type: String,
      required: true,
      alias: "placeName",
    },

    place_type: {
      type: String,
      required: true,
      alias: "placeType",
    },

    source: {
      type: String,
      required: true,
    },

    timezone: {
      type: String,
      required: true,
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

LocationSchema.index({ query: 1, lat: 1, lon: 1, source: 1 }, { unique: true });

const Location = new mongoose.model("Location", LocationSchema);

module.exports = Location;
