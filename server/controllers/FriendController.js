const FriendRequest = require("../models/FriendRequestModel");
const Friendship = require("../models/FriendshipModel");
const withTransaction = require("../utils/WithTransaction");
const HttpError = require("../utils/HttpError");
const tokenDecode = require("../utils/tokenDecode");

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
            400
          );
        }
      }

      const [friendRequest] = await FriendRequest.create(
        [
          {
            sender_id: senderId,
            receiver_id,
            receiverId,
          },
        ],
        { session }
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
      const { requestId } = req.body;

      if (!requestId) throw new HttpError("Request ID is required", 400);

      const friendRequest = await FriendRequest.findOne({
        _id: requestId,
        receiver_id: userId,
        status: "pending",
      }).session(session);

      if (!friendRequest) throw new HttpError("Friend request not found", 404);

      friendRequest.status = "accepted";
      await friendRequest.save({ session });

      await Friendship.create(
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
        { session }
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

module.exports = { sendFriendRequest, acceptFriendRequest };
