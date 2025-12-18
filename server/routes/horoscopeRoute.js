const express = require("express");
const router = express.Router();
const { generateHoroscope } = require("../controllers/horoscopeController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/generate/daily", generateHoroscope);

module.exports = router;
