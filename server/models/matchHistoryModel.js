const mongoose = require("mongoose");
const {
  deleteCloudinaryResource,
  getPublicIdFromUrl,
} = require("../helpers/cloudinaryDeleteResourceHelper");

const MAX_MATCH_HISTORY_PER_USER = 10;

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

const MatchHistorySchema = new mongoose.Schema(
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

    is_saved: {
      type: Boolean,
      default: false,
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

MatchHistorySchema.pre("save", async function () {
  if (this.isNew) {
    const matchCount = await this.constructor.countDocuments({
      user_id: this.user_id,
    });

    if (matchCount >= MAX_MATCH_HISTORY_PER_USER) {
      const toDeleteMatch = await this.constructor.findOneAndDelete(
        { user_id: this.user_id },
        { sort: { created_at: 1 } },
      );

      if (!toDeleteMatch.is_saved && toDeleteMatch.personB?.image) {
        const publicId = getPublicIdFromUrl(toDeleteMatch.personB.image);

        if (publicId) {
          deleteCloudinaryResource(publicId, "image").catch((err) => {
            console.error("Failed to delete image from Cloudinary:", err);
          });
        }
      }
    }
  }
});

const MatchHistory = mongoose.model("MatchHistory", MatchHistorySchema);

module.exports = MatchHistory;
