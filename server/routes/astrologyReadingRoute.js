const express = require("express");
const router = express.Router();
const {
  getPlanetPositions,
  getAscendantsAndHouses,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/planet-positions", getPlanetPositions);

router.get("/v1/ascendants", getAscendantsAndHouses);

module.exports = router;
