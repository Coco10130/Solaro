const express = require("express");
const router = express.Router();
const {
  getNatalChart,
  getElementalBalance,
  getChartPlanets,
} = require("../controllers/chartController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal", getNatalChart);

router.get("/v1/elemental-balance", getElementalBalance);

router.get("/v1/chart-planets", getChartPlanets);

module.exports = router;
