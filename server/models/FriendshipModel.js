const mongoose = require("mongoose");

const FriendshipSchema = (mongoose.Schema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    friend_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "friendId",
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updated_at: "updated_at",
    },
  }
));

FriendshipSchema.index({ user_id: 1, friend_id: 1 }, { unique: true });

const Friendship = mongoose.model("Friendship", FriendshipSchema);

module.exports = Friendship;
