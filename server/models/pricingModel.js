const mongoose = require("mongoose");

const PricingSchema = mongoose.Schema(
  {
    type: {
      type: String,
      required: true,
    },

    price: {
      type: Number,
      required: true,
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

const Pricing = mongoose.model("pricing", PricingSchema);

module.exports = Pricing;
