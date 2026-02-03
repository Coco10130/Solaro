const express = require("express");
const router = express.Router();
const {
  getPlanetaryHours,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/planetary-hours", getPlanetaryHours);

module.exports = router;
