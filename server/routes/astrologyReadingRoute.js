const express = require("express");
const router = express.Router();
const {
  getPlanetPositions,
  getAscendantsAndHouses,
  getAspectsAndPoints,
  getUserTransits,
  getPlanetReadings,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/planet-positions", getPlanetPositions);

router.get("/v1/ascendants", getAscendantsAndHouses);

router.get("/v1/aspects-points", getAspectsAndPoints);

router.get("/v1/transits", getUserTransits);

router.get("/v1/natal-planet/:planet", getPlanetReadings);

module.exports = router;
