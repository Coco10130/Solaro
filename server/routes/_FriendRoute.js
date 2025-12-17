const express = require("express");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");
const {
  sendFriendRequest,
  acceptFriendRequest,
  rejectFriendRequest,
  getPendingRequests,
  getFriends,
  cancelFriendRequest,
  removeFriend,
} = require("../controllers/FriendController");

const router = express.Router();

router.use(clientAuthMiddleware);

router.post("/v1/send/request", sendFriendRequest); // working

router.post("/v1/accept/request/:requestId", acceptFriendRequest); // working

router.delete("/v1/reject/request/:requestId", rejectFriendRequest); // working

router.delete("/v1/cancel/request/:requestId", cancelFriendRequest); // working

router.get("/v1/pending/requests", getPendingRequests); // working

router.get("/v1/friends", getFriends);

router.delete("/v1/unfriend/:friendId", removeFriend); // working

module.exports = router;
