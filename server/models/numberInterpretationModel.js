const mongoose = require("mongoose");

const NumberInterpretationSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    title: {
      type: String,
      required: true,
    },

    description: {
      type: String,
      required: true,
    },

    tags: {
      type: [String],
      default: [],
    },

    date: {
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

NumberInterpretationSchema.index({ user_id: 1, date: 1 }, { unique: true });

const NumberInterpretation = mongoose.model(
  "NumberInterpretation",
  NumberInterpretationSchema,
);

module.exports = NumberInterpretation;
