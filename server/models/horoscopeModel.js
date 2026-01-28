const mongoose = require("mongoose");

const HoroscopeSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    horoscope: {
      type: String,
      required: true,
    },

    date: {
      type: Date,
      required: true,
      default: () => {
        const d = new Date();
        d.setHours(0, 0, 0, 0);
        return d;
      },
    },

    heading: {
      type: String,
      required: true,
    },

    tags: {
      type: [String],
      default: [],
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

HoroscopeSchema.index({ user_id: 1, date: 1 }, { unique: true });

const HoroscopeModel = mongoose.model("Horoscope", HoroscopeSchema);

module.exports = HoroscopeModel;
