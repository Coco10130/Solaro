const express = require("express");
const {
  manualCompatibilityCheck,
  saveCompatibilityResult,
  getSavedCompatibility,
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
  manualCompatibilityCheck
);

router.post("/v1/save", saveCompatibilityResult);

router.get("/v1/get/saves", getSavedCompatibility);

module.exports = router;
