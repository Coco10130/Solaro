const mongoose = require("mongoose");
const { elementalTips } = require("../services/astroService");

const ElementalTipSchema = new mongoose.Schema(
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

    tips: {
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

ElementalTipSchema.index(
  {
    user_id: 1,
    local_date: 1,
  },
  { unique: true }
);

const ElementalTips = mongoose.model("ElementalTips", ElementalTipSchema);

module.exports = ElementalTips;
