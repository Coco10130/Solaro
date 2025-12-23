const mongoose = require("mongoose");

const TipsSchema = mongoose.Schema(
  {
    key: {
      type: String,
      required: true,
    },

    title: {
      type: String,
      required: true,
    },

    tip: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  }
);

const CosmicTipsSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
    },

    local_date: {
      type: String,
      required: true,
      index: true,
    },

    tips: {
      type: [TipsSchema],
      required: true,
      default: [],
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

CosmicTipsSchema.index({ user_id: 1, local_date: 1 }, { unique: true });

const CosmicTips = mongoose.model("CosmicTips", CosmicTipsSchema);

module.exports = CosmicTips;
