const mongoose = require("mongoose");

const BirthPlaceSchema = mongoose.Schema({
  name: {
    type: String,
    required: true,
  },

  lat: {
    type: Number,
    required: true,
  },

  lon: {
    type: Number,
    required: true,
  },

  timezone: {
    type: String,
    required: true,
  },
});

const UserDetailsSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    birth_date: {
      type: String,
      alias: "birthDate",
    },

    gender: {
      type: String,
      enum: ["male", "female", "prefer not to say", "transgender"],
      required: true,
    },

    relationship_status: {
      type: String,
      enum: [
        "single",
        "in a relationship",
        "cohabitants",
        "complicated",
        "married",
        "separated",
        "engaged",
        "divorced",
        "widowed",
        "",
      ],
      default: "",
      alias: "relationshipStatus",
    },

    birth_place: {
      type: BirthPlaceSchema,
      alias: "birthPlace",
      required: true,
    },

    contact: {
      type: String,
      required: false,
    },

    zodiac_sign: {
      type: String,
      required: true,
      alias: "zodiacSign",
    },

    subscription_tier: {
      type: String,
      enum: ["free", "premium"],
      default: "free",
      alias: "subscriptionTier",
    },

    subscription_status: {
      type: String,
      enum: ["inactive", "active", "past_due", "canceled"],
      default: "inactive",
    },

    payment_provider: {
      type: String,
      enum: ["stripe", ""],
      default: "",
    },

    stripe_customer_id: {
      type: String,
      default: "",
    },

    stripe_subscription_id: {
      type: String,
      default: "",
    },

    subscription_current_period_end: {
      type: Date,
      default: null,
    },

    subscription_cancel_at_period_end: {
      type: Boolean,
      default: false,
    },

    subscription_cancel_at: {
      type: Date,
      default: null,
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

UserDetailsSchema.index({ user_id: 1 }, { unique: true });

const UserDetails = mongoose.model("UserDetails", UserDetailsSchema);
module.exports = UserDetails;
