const mongoose = require("mongoose");

const NotificationSchema = new mongoose.Schema(
  {
    receiver_id: {
      type: mongoose.Schema.Types.ObjectId,
      required: true,
      ref: "User",
      alias: "receiverId",
    },

    sender_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      default: null,
      alias: "senderId",
    },

    type: {
      type: String,
      enum: ["user", "system"],
      required: true,
    },

    image: {
      type: String,
      default: null,
    },

    title: {
      type: String,
      required: true,
    },

    content: {
      type: String,
      required: true,
    },

    action_url: {
      type: String,
      default: null,
      alias: "actionUrl",
    },

    is_read: {
      type: Boolean,
      default: false,
      alias: "isRead",
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

const Notification = mongoose.model("notification", NotificationSchema);

module.exports = Notification;
