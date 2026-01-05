const mongoose = require("mongoose");

const ScoreValueSchema = mongoose.Schema(
  {
    value: {
      type: Number,
      required: true,
    },

    description: {
      type: String,
      required: true,
    },
  },
  {
    _id: false,
  }
);

const ScoreSchema = mongoose.Schema(
  {
    love_emotional: {
      type: ScoreValueSchema,
      required: true,
    },

    communication: {
      type: ScoreValueSchema,
      required: true,
    },

    chemistry: {
      type: ScoreValueSchema,
      required: true,
    },

    long_term: {
      type: ScoreValueSchema,
      required: true,
    },
  },
  {
    _id: false,
  }
);

const SummarySchema = mongoose.Schema(
  {
    zodiac_pairing: {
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
  },
  {
    _id: false,
  }
);

const KeyHighlightSchema = mongoose.Schema(
  {
    strengths: {
      type: [String],
      required: true,
    },

    challenges: {
      type: [String],
      required: true,
    },
  },
  {
    _id: false,
  }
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
  }
);

const SavedMatchSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
    },

    personA: {
      type: PersonSchema,
      required: true,
    },

    personB: {
      type: PersonSchema,
      required: true,
    },

    summary: {
      type: SummarySchema,
      required: true,
    },

    scores: {
      type: ScoreSchema,
      required: true,
    },

    key_highlights: {
      type: KeyHighlightSchema,
      required: true,
    },

    cosmic_tip: {
      type: String,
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

const SavedMatch = mongoose.model("SavedMatch", SavedMatchSchema);

module.exports = SavedMatch;
