const FriendRequest = require("../models/friendRequestModel.js");
const UserDetails = require("../models/userDetailsModel.js");
const Friendship = require("../models/friendshipModel.js");
const User = require("../models/userModel.js");
const withTransaction = require("../utils/withTransaction.js");
const HttpError = require("../utils/httpErrorUtil.js");
const tokenDecode = require("../helpers/tokenDecoderHelper.js");

const sendFriendRequest = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const senderId = userToken.id;
      const { receiverId } = req.body;

      if (!receiverId) throw new HttpError("Receiver ID is required", 400);

      if (senderId === receiverId)
        throw new HttpError("You can't add yourself as a friend", 400);

      const receiver = await User.findById(receiverId).session(session);
      if (!receiver) throw new HttpError("User not found", 404);

      const existingFriendship = await Friendship.findOne({
        user_id: senderId,
        friend_id: receiverId,
      }).session(session);

      if (existingFriendship)
        throw new HttpError("Already friends with this user", 400);

      const existingRequest = await FriendRequest.findOne({
        status: "pending",
        $or: [
          { sender_id: senderId, receiver_id: receiverId },
          { sender_id: receiverId, receiver_id: senderId },
        ],
      }).session(session);

      if (existingRequest) {
        if (existingRequest.sender_id.toString() === senderId) {
          throw new HttpError("Friend request already sent", 400);
        } else {
          throw new HttpError(
            "This user already sent you a friend request",
            400,
          );
        }
      }

      const [friendRequest] = await FriendRequest.create(
        [
          {
            sender_id: senderId,
            receiver_id: receiverId,
          },
        ],
        { session },
      );

      return {
        message: "Friend request sent successfully",
        friendRequest,
      };
    });
    return res.status(201).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const acceptFriendRequest = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;
      const { requestId } = req.params;

      if (!requestId) throw new HttpError("Request ID is required", 400);

      const friendRequest = await FriendRequest.findOne({
        _id: requestId,
        receiver_id: userId,
        status: "pending",
      }).session(session);

      if (!friendRequest) throw new HttpError("Friend request not found", 404);

      friendRequest.status = "accepted";
      await friendRequest.save({ session });

      await Friendship.insertMany(
        [
          {
            user_id: friendRequest.sender_id,
            friend_id: friendRequest.receiver_id,
          },
          {
            user_id: friendRequest.receiver_id,
            friend_id: friendRequest.sender_id,
          },
        ],
        { session, ordered: true },
      );

      return { message: "Friend request accepted" };
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const rejectFriendRequest = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;
      const { requestId } = req.params;

      const friendRequest = await FriendRequest.findOneAndDelete(
        { _id: requestId, receiver_id: userId, status: "pending" },
        { session },
      );

      if (!friendRequest) throw new HttpError("Friend request not found", 404);

      return { message: "Friend request rejected" };
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const cancelFriendRequest = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;
      const { requestId } = req.params;

      if (!requestId) throw new HttpError("Request ID is required", 400);

      const friendRequest = await FriendRequest.findOneAndDelete({
        _id: requestId,
        sender_id: userId,
        status: "pending",
      }).session(session);

      if (!friendRequest) throw new HttpError("Friend request not found", 404);

      return { message: "Friend request cancelled" };
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getPendingRequests = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const requests = await FriendRequest.find({
      receiver_id: userId,
      status: "pending",
    }).populate("sender_id", "name email user_image");

    return res.status(200).json({ data: requests });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

const getFriends = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const friendships = await Friendship.find({
      user_id: userId,
    }).populate("friend_id", "email user_image full_name");

    const friends = await Promise.all(
      friendships.map(async (f) => {
        const friendUserId = f.friend_id._id;

        const rawUserDetails = await UserDetails.findOne({
          user_id: friendUserId,
        })
          .select("birth_date birth_place")
          .lean();

        const birthPlace = rawUserDetails?.birth_place;

        const userDetails = {
          birth_date: rawUserDetails?.birth_date || null,
          birth_place: birthPlace?.name || null,
          lon: birthPlace?.lon || null,
          lat: birthPlace?.lat || null,
          timezone: birthPlace?.timezone || null,
        };

        const data = {
          ...f.friend_id.toObject(),
          user_id: friendUserId,
          user_details: userDetails,
        };

        return data;
      }),
    );

    return res.status(200).json({ data: friends });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const removeFriend = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;
      const { friendId } = req.params;

      const friendship = await Friendship.findOne({
        user_id: userId,
        friend_id: friendId,
      }).session(session);

      if (!friendship) throw new HttpError("Friendship not found", 404);

      await Friendship.deleteMany({
        $or: [
          { user_id: userId, friend_id: friendId },
          { user_id: friendId, friend_id: userId },
        ],
      }).session(session);

      await FriendRequest.deleteOne({
        $or: [
          { sender_id: userId, receiver_id: friendId },
          { sender_id: friendId, receiver_id: userId },
        ],
      }).session(session);

      return { message: "Friend removed successfully" };
    });

    return res.status(200).json(result);
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  sendFriendRequest,
  acceptFriendRequest,
  rejectFriendRequest,
  getPendingRequests,
  getFriends,
  cancelFriendRequest,
  removeFriend,
};
