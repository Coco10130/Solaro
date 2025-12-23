const mongoose = require("mongoose");

const GuidanceSchema = mongoose.Schema(
  {
    dos: {
      type: [String],
      required: true,
      default: [],
    },

    donts: {
      type: [String],
      required: true,
      default: [],
    },
  },
  {
    _id: false,
  }
);

const DailyGuidanceSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    local_date: {
      type: String,
      required: true,
    },

    guidance: {
      type: GuidanceSchema,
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

DailyGuidanceSchema.index({ user_id: 1, local_date: 1 }, { unique: true });

const DailyGuidance = mongoose.model("DailyGuidance", DailyGuidanceSchema);

module.exports = DailyGuidance;
