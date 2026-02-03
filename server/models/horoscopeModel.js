const mongoose = require("mongoose");

const TodayFocusSchema = mongoose.Schema(
  {
    horoscope: {
      type: String,
      required: true,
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
  { _id: false },
);

const DayAtGlanceSchema = mongoose.Schema(
  {
    heading: {
      type: String,
      required: true,
    },

    description: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  },
);

const HoroscopeSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    date: {
      type: String,
      required: true,
    },

    today_focus: {
      type: TodayFocusSchema,
      required: true,
    },

    day_at_glance: {
      love: DayAtGlanceSchema,
      work: DayAtGlanceSchema,
      self: DayAtGlanceSchema,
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

const Horoscope = mongoose.model("Horoscope", HoroscopeSchema);

module.exports = Horoscope;
