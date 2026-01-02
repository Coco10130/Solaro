const multer = require("multer");
const path = require("path");

/* =================== LIMITS =================== */
const MAX_IMAGE_BYTES = 5 * 1024 * 1024; // 5 MB
const MAX_VIDEO_BYTES = 20 * 1024 * 1024; // 20 MB

/* =================== ALLOWED TYPES =================== */
const allowedImageExtensions = [".jpg", ".jpeg", ".png", ".webp"];
const allowedImageMimes = new Set(["image/jpeg", "image/png", "image/webp"]);

const allowedVideoExtensions = [".mp4", ".mov", ".avi"];

/* =================== HELPERS =================== */
const hasAllowedImageExt = (filename) =>
  allowedImageExtensions.includes(path.extname(filename).toLowerCase());

const hasAllowedVideoExt = (filename) =>
  allowedVideoExtensions.includes(path.extname(filename).toLowerCase());

// Magic number sniffing
const sniffImageType = (buffer) => {
  if (!buffer || buffer.length < 12) return "other";

  // JPEG
  if (buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff) {
    return "jpeg";
  }

  // PNG
  if (
    buffer[0] === 0x89 &&
    buffer[1] === 0x50 &&
    buffer[2] === 0x4e &&
    buffer[3] === 0x47 &&
    buffer[4] === 0x0d &&
    buffer[5] === 0x0a &&
    buffer[6] === 0x1a &&
    buffer[7] === 0x0a
  ) {
    return "png";
  }

  // WebP
  if (
    buffer[0] === 0x52 &&
    buffer[1] === 0x49 &&
    buffer[2] === 0x46 &&
    buffer[3] === 0x46 &&
    buffer[8] === 0x57 &&
    buffer[9] === 0x45 &&
    buffer[10] === 0x42 &&
    buffer[11] === 0x50
  ) {
    return "webp";
  }

  return "other";
};

/* =================== TYPE CHECKERS =================== */
const isImageStrict = (file) => {
  const extOk = hasAllowedImageExt(file.originalname);
  const mimeOk = allowedImageMimes.has(file.mimetype);
  return extOk && mimeOk;
};

const isVideoLoose = (file) => {
  const extOk = hasAllowedVideoExt(file.originalname);
  const mimeOk = file.mimetype && file.mimetype.startsWith("video/");
  return extOk && mimeOk;
};

/* =================== MULTER =================== */
const fileFilterUpload = (req, file, cb) => {
  if (isImageStrict(file) || isVideoLoose(file)) {
    return cb(null, true);
  }

  return cb(
    new Error(
      "Only JPG, JPEG, PNG, WEBP (images) and MP4, MOV, AVI (videos) are allowed."
    ),
    false
  );
};

const upload = multer({
  storage: multer.memoryStorage(),
  fileFilter: fileFilterUpload,
  limits: { fileSize: MAX_VIDEO_BYTES },
});

/* =================== SIZE + SIGNATURE ENFORCER =================== */
const enforceFileSizeByType = (req, res, next) => {
  const gatherFiles = () => {
    if (req.file) return [req.file];
    if (Array.isArray(req.files)) return req.files;
    if (req.files && typeof req.files === "object")
      return Object.values(req.files).flat();
    return [];
  };

  const files = gatherFiles();

  for (const f of files) {
    const size = f.size ?? f.buffer?.length ?? 0;

    if (isImageStrict(f)) {
      if (size > MAX_IMAGE_BYTES) {
        const err = new Error("Image exceeds 5 MB limit.");
        err.status = 413;
        err.code = "IMAGE_TOO_LARGE";
        err.field = f.fieldname;
        return next(err);
      }

      const kind = sniffImageType(f.buffer);
      if (!["jpeg", "png", "webp"].includes(kind)) {
        const err = new Error(
          "Invalid image content. Only JPEG, PNG, WEBP images are accepted."
        );
        err.status = 415;
        err.code = "IMAGE_UNSUPPORTED_SIGNATURE";
        err.field = f.fieldname;
        return next(err);
      }
      continue;
    }

    if (isVideoLoose(f)) {
      if (size > MAX_VIDEO_BYTES) {
        const err = new Error("Video exceeds 20 MB limit.");
        err.status = 413;
        err.code = "VIDEO_TOO_LARGE";
        err.field = f.fieldname;
        return next(err);
      }
      continue;
    }

    // Hard reject anything else
    const err = new Error(
      "Unsupported file. Only JPG, JPEG, PNG, WEBP (images) and MP4, MOV, AVI (videos) are allowed."
    );
    err.status = 415;
    err.code = "UNSUPPORTED_FILE_TYPE";
    err.field = f.fieldname;
    return next(err);
  }

  return next();
};

/* =================== ERROR HANDLER =================== */
const multerErrorHandler = (err, req, res, next) => {
  if (err && err.code === "LIMIT_FILE_SIZE") {
    return res.status(413).json({
      errorMessage: "File too large. Max 20 MB for videos and 5 MB for images.",
    });
  }

  if (err) {
    const status = err.status || 400;
    return res.status(status).json({
      errorMessage: err.message || "Upload failed.",
      code: err.code,
      field: err.field,
    });
  }

  return next();
};

module.exports = {
  upload,
  enforceFileSizeByType,
  multerErrorHandler,
};
