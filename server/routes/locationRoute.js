const express = require("express");
const router = express.Router();
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const { searchLocation } = require("../controllers/locationController");

router.use(clientAuthMiddleware);

router.get("/v1/search", searchLocation);

module.exports = router;
