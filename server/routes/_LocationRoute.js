const express = require("express");
const router = express.Router();
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");
const { searchLocation } = require("../controllers/LocationController");

router.use(clientAuthMiddleware);

router.get("/v1/search", searchLocation);

module.exports = router;
