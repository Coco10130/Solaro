const mongoose = require("mongoose");

const ChallengeSchema = new mongoose.Schema(
  {
    title: {
      type: String,
      required: true,
    },

    severity: {
      type: String,
      enum: ["warning", "caution", "info"],
      required: true,
    },

    description: {
      type: String,
      required: true,
    },

    advice: {
      type: String,
      required: true,
    },

    focus_level: {
      type: Number,
      required: true,
    },
  },
  { _id: false },
);

const DailyChallengeSchema = new mongoose.Schema(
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

    challenge: {
      type: ChallengeSchema,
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

DailyChallengeSchema.index({ user_id: 1, date: 1 }, { unique: true });

const DailyChallenge = mongoose.model("DailyChallenge", DailyChallengeSchema);

module.exports = DailyChallenge;
