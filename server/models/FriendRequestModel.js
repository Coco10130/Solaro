const mongoose = request("mongoose");

const FriendRequestSchema = new mongoose.Schema(
  {
    sender_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "senderId",
    },

    receiver_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "receiverId",
    },

    status: {
      type: String,
      enum: ["pending", "accepted", "rejected"],
      default: "pending",
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updated_at: "updated_at",
    },
  }
);

FriendRequestSchema.index({ sender_id: 1, receiver_id: 1 }, { unique: true });

const FriendRequest = mongoose.model("FriendRequest", FriendRequestSchema);

module.exports = FriendRequest;
