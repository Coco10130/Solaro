const mongoose = require("mongoose");

const NotificationSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      default: null,
      alias: "userId",
    },

    type: {
      type: String,
      enum: ["horoscope", "reading", "lucky_date", "cosmic", "purchase"],
      required: true,
    },

    title: {
      type: String,
      required: true,
    },

    body: {
      type: String,
      required: true,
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
  },
);

const Notification = mongoose.model("Notification", NotificationSchema);

module.exports = Notification;
