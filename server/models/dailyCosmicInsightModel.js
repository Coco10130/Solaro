const mongoose = require("mongoose");

const DailyCosmicInsightSchema = new mongoose.Schema(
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

    title: {
      type: String,
      required: true,
    },

    message: {
      type: String,
      required: true,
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

DailyCosmicInsightSchema.index({ user_id: 1, date: 1 }, { unique: true });

const DailyCosmicInsight = mongoose.model(
  "DailyCosmicInsight",
  DailyCosmicInsightSchema,
);

module.exports = DailyCosmicInsight;
