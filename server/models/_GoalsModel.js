const mongoose = require("mongoose");

const GoalsSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    goals_lists: {
      type: [String],
      default: [],
      alias: "goalsList",
    },

    interests: {
      type: [String],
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

GoalsSchema.index({ user_id: 1 }, { unique: true });

const Goals = mongoose.model("Goals", GoalsSchema);
module.exports = Goals;
