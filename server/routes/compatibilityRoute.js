const express = require("express");
const {
  manualCompatibilityCheck,
  getCompatibilityHistory,
  saveCompatibilityResult,
  getSavedCompatibility,
  getCompatibilityInsights,
} = require("../controllers/compatibilityController");
const router = express.Router();
const { clientAuthMiddleware } = require("../middlewares/authMiddleware");
const {
  upload,
  enforceFileSizeByType,
} = require("../middlewares/multerMiddleware");

router.use(clientAuthMiddleware);

router.post(
  "/v1/manual-check",
  upload.fields([
    { name: "personAImage", maxCount: 1 },
    { name: "personBImage", maxCount: 1 },
  ]),
  enforceFileSizeByType,
  manualCompatibilityCheck,
);

router.post("/v1/save/:matchId", saveCompatibilityResult);

router.get("/v1/get/history", getCompatibilityHistory);

router.get("/v1/get/saves", getSavedCompatibility);

router.get("/v1/insights", getCompatibilityInsights);

module.exports = router;
