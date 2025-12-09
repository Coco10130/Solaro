const express = require("express");
const router = express.Router();
const passport = require("passport");
const { googleAuthCallback } = require("../controller/AuthController");

router.get(
  "/google",
  passport.authenticate("google", {
    scope: ["profile", "email"],
    prompt: "select_account",
  })
);

router.get(
  "/google/callback",
  passport.authenticate("google", {
    session: false,
  }),
  googleAuthCallback
);

module.exports = router;
