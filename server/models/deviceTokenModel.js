const mongoose = require("mongoose");

const DeviceTokenSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    token: {
      type: String,
      required: true,
      trim: true,
    },

    platform: {
      type: String,
      enum: ["android", "ios"],
      required: true,
    },

    is_active: {
      type: Boolean,
      default: true,
      alias: "isActive",
    },

    last_seen_at: {
      type: Date,
      default: Date.now,
      alias: "lastSeenAt",
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  },
);

DeviceTokenSchema.index({ token: 1 }, { unique: true });
DeviceTokenSchema.index({ user_id: 1, is_active: 1 });

const DeviceToken = mongoose.model("DeviceToken", DeviceTokenSchema);

module.exports = DeviceToken;
