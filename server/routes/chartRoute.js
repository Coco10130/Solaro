const express = require("express");
const router = express.Router();
const { getNatalChart } = require("../controllers/chartController");
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.get("/v1/natal", getNatalChart);

module.exports = router;
