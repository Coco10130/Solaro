const express = require("express");
const {
  manualCompatibilityCheck,
} = require("../controllers/compatibilityController");
const router = express.Router();
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");

router.use(clientAuthMiddleware);

router.post("/manual-check", manualCompatibilityCheck);

module.exports = router;
