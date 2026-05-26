const mongoose = require("mongoose");

const VoidInsightSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    // category: {
    //   type: String,
    //   enum: ["love", "social", "work", "self"],
    //   required: true,
    // },

    question: {
      type: String,
      required: true,
    },

    insight: {
      type: String,
      required: true,
    },

    local_date: {
      type: String,
      required: true,
      alias: "localDate",
    },
    // Auto-delete after 30 days (keeps history but not forever)
    expires_at: {
      type: Date,
      default: () => new Date(Date.now() + 30 * 24 * 60 * 60 * 1000), // 30 days
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

// Index for efficient queries
VoidInsightSchema.index({ user_id: 1, local_date: 1 });

// TTL Index: Auto-delete old insights after 30 days
VoidInsightSchema.index({ expires_at: 1 }, { expireAfterSeconds: 0 });

const VoidInsight = mongoose.model("VoidInsight", VoidInsightSchema);
module.exports = VoidInsight;
