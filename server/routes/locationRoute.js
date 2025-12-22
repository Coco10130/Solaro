const express = require("express");
const router = express.Router();
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const {
  searchLocationOpenStreet,
  searchLocationMapBox,
} = require("../controllers/locationController");

router.use(clientAuthMiddleware);

router.get("/v2/search", searchLocationOpenStreet);

router.get("/v1/search", searchLocationMapBox);

module.exports = router;
