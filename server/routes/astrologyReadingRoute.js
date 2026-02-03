const express = require("express");
const router = express.Router();
const {
  getPlanetaryHours,
  getAscendantsAndHouses,
} = require("../controllers/astrologyReadingsController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/planetary-hours", getPlanetaryHours);

router.get("/v1/ascendants", getAscendantsAndHouses);

module.exports = router;
