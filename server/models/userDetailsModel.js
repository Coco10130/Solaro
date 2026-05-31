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

    subscription_type: {
      type: String,
      enum: ["paid", "free"],
      default: "free",
      alias: "subscriptionStatus",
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
