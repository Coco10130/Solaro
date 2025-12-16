const express = require("express");
const router = express.Router();
const { generateHoroscope } = require("../controllers/HoroscopeController");
const { clientAuthMiddleware } = require("../middlewares/AuthMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/generate/daily", generateHoroscope);

module.exports = router;
