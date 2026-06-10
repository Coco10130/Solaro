const express = require("express");
const router = express.Router();
const passport = require("passport");
const { authRateLimiter } = require("../middlewares/rateLimiterMiddleware");
const {
  googleAuthCallback,
  clientLogin,
  googleAndroidLogin,
  googleAndroidRegister,
  emailOtp,
  verifyOTP,
  register,
} = require("../controllers/authController");

router.use(authRateLimiter);

// Start Google login
// router.get(
//   "/v1/google/login",
//   passport.authenticate("google", {
//     scope: ["profile", "email"],
//     prompt: "select_account",
//   }),
// );

// Start Apple login
router.get("/v1/apple/login", passport.authenticate("apple"));

// Google callback
// router.get(
//   "/v1/google/callback",
//   passport.authenticate("google", {
//     session: false,
//   }),
//   googleAuthCallback,
// );

router.post("/v1/email/otp", emailOtp);

router.post("/v1/verify-otp", verifyOTP);

router.post("/v1/register", register);

// Apple callback
router.post(
  "/v1/apple/callback",
  passport.authenticate("apple", {
    failureRedirect: "/login",
    successRedirect: "/dashboard",
  }),
);

router.post("/v1/google/android/login", googleAndroidLogin);

router.post("/v1/google/android/register", googleAndroidRegister);

router.post("/client/login", clientLogin);

module.exports = router;
