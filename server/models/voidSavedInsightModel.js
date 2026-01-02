const mongoose = require("mongoose");

const VoidSavedInsightSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    // Reference to original insight (optional, may be deleted)
    original_insight_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "VoidInsight",
      alias: "originalInsightId",
    },

    category: {
      type: String,
      enum: ["love", "social", "work", "self"],
      required: true,
    },

    question: {
      type: String,
      required: true,
    },

    insight: {
      type: String,
      required: true,
    },

    saved_date: {
      type: String,
      required: true,
      alias: "savedDate",
    },

  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

// Index for efficient queries
VoidSavedInsightSchema.index({ user_id: 1, category: 1 });

// Prevent duplicate saves of same question
VoidSavedInsightSchema.index(
  { user_id: 1, question: 1 },
  { unique: true }
);

const VoidSavedInsight = mongoose.model("VoidSavedInsight", VoidSavedInsightSchema);
module.exports = VoidSavedInsight;