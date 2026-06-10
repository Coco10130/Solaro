const mongoose = require("mongoose");

const TransitTimingSchema = new mongoose.Schema(
  {
    label: {
      type: String,
      required: true,
    },

    date: {
      type: String,
      required: true,
    },

    time: {
      type: String,
      required: true,
    },

    is_today: {
      type: Boolean,
      required: true,
    },
  },
  { _id: false },
);

const TransitIntensitySchema = new mongoose.Schema(
  {
    level: {
      type: String,
      enum: ["Light", "Moderate", "Strong", "Intense"],
      required: true,
    },

    orb: {
      type: Number,
      required: true,
    },

    orb_display: {
      type: String,
      required: true,
    },
  },
  { _id: false },
);

const TransitDetailsSchema = new mongoose.Schema(
  {
    transit_planet: {
      type: String,
      required: true,
    },

    natal_planet: {
      type: String,
      required: true,
    },

    aspect: {
      type: String,
      required: true,
    },
  },
  { _id: false },
);

const TransitCardSchema = new mongoose.Schema(
  {
    id: {
      type: String,
      required: true,
    },

    title: {
      type: String,
      required: true,
    },

    category: {
      type: String,
      enum: ["harmonious", "tension", "neutral"],
      required: true,
    },

    theme: {
      type: String,
      required: true,
    },

    meaning: {
      type: String,
      required: true,
    },

    guidance: {
      type: String,
      required: true,
    },

    watch_out_for: {
      type: String,
      required: true,
    },

    best_use: {
      type: String,
      required: true,
    },

    timing: {
      type: TransitTimingSchema,
      required: true,
    },

    intensity: {
      type: TransitIntensitySchema,
      required: true,
    },

    astrology_details: {
      type: TransitDetailsSchema,
      required: true,
    },
  },
  { _id: false },
);

const UserTransitSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    date: {
      type: String,
      required: true,
    },

    transits: {
      type: [TransitCardSchema],
      required: true,
      default: [],
    },

    interpretation_source: {
      type: String,
      enum: ["deterministic", "ai"],
      default: "deterministic",
      alias: "interpretationSource",
    },

    subscription_tier: {
      type: String,
      enum: ["free", "premium"],
      default: "free",
      alias: "subscriptionTier",
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

UserTransitSchema.index({ user_id: 1, date: 1 }, { unique: true });

const UserTransit = mongoose.model("UserTransit", UserTransitSchema);

module.exports = UserTransit;
