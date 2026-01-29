const mongoose = require("mongoose");

const AffirmationSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    affirmation: {
      type: String,
      required: true,
    },

    date: {
      type: String,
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

AffirmationSchema.index({ user_id: 1, date: 1 }, { unique: true });

const Affirmation = mongoose.model("Affirmation", AffirmationSchema);

module.exports = Affirmation;
