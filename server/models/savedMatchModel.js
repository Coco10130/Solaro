const mongoose = require("mongoose");

const SummarySchema = mongoose.Schema(
  {
    relationship_type: {
      type: String,
      required: true,
    },

    total_score: {
      type: Number,
      required: true,
    },

    tagline: {
      type: String,
      required: true,
    },

    match_label: {
      type: String,
      required: true,
    },

    zodiac_pairing: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  },
);

const KeyInsightsValueSchema = mongoose.Schema(
  {
    title: {
      type: String,
      required: true,
    },

    bullets: {
      type: [String],
      required: true,
    },
  },
  {
    _id: false,
  },
);

const KeyInsightsSchema = mongoose.Schema(
  {
    strengths: {
      type: KeyInsightsValueSchema,
      required: true,
    },

    challenges: {
      type: KeyInsightsValueSchema,
      required: true,
    },
  },
  {
    _id: false,
  },
);

const PersonSchema = mongoose.Schema(
  {
    image: {
      type: String,
      required: true,
    },

    name: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  },
);

const CompatibilityDataSchema = mongoose.Schema(
  {
    summary: {
      type: SummarySchema,
      required: true,
    },

    key_insights: {
      type: KeyInsightsSchema,
      required: true,
    },

    cosmic_tip: {
      text: {
        type: String,
        required: true,
      },
    },
  },
  {
    _id: false,
  },
);

const SavedMatchSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    compatibility_data: {
      type: CompatibilityDataSchema,
    },

    personB: {
      type: PersonSchema,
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

const SavedMatch = mongoose.model("SavedMatch", SavedMatchSchema);

module.exports = SavedMatch;
