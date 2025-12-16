const mongoose = require("mongoose");

const UserSchema = new mongoose.Schema(
  {
    user_name: {
      type: String,
      alias: "userName",
    },

    auth_provider: {
      type: String,
      enum: ["apple", "google"],
      alias: "authProvider",
    },

    provider_user_id: {
      type: String,
      index: true,
      alias: "providerUserId",
    },

    email: {
      type: String,
      lowercase: true,
      trim: true,
    },

    user_image: {
      type: String,
      alias: "userImage",
    },

    role: {
      type: String,
      enum: ["user", "admin"],
      default: "user",
    },

    password: {
      type: String,
      required: false,
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

UserSchema.index({ auth_provider: 1, provider_user_id: 1 }, { unique: true });

const User = mongoose.model("User", UserSchema);

module.exports = User;
