const express = require("express");
const router = express.Router();
const {
  getNatalChart,
  getElementalBalance,
} = require("../controllers/chartController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal", getNatalChart);

router.get("/v1/elemental-balance", getElementalBalance);

module.exports = router;
