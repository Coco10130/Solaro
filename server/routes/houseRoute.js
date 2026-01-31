const express = require("express");
const router = express.Router();
const { userHousePlacements } = require("../controllers/houseController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/placements", userHousePlacements);

module.exports = router;
