const mongoose = require("mongoose");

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

    pair_key: {
      type: String,
      required: true,
      alias: "pairKey",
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
      updatedAt: "updated_at",
    },
  }
);

FriendRequestSchema.index({ sender_id: 1, receiver_id: 1 }, { unique: true });
FriendRequestSchema.index(
  { pair_key: 1 },
  {
    unique: true,
    partialFilterExpression: { pair_key: { $type: "string" } },
  },
);

FriendRequestSchema.pre("validate", function setPairKey(next) {
  if (this.sender_id && this.receiver_id) {
    this.pair_key = [this.sender_id.toString(), this.receiver_id.toString()]
      .sort()
      .join(":");
  }

  next();
});

const FriendRequest = mongoose.model("FriendRequest", FriendRequestSchema);

module.exports = FriendRequest;
