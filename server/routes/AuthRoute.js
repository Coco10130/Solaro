const express = require("express");
const router = express.Router();
const passport = require("passport");
const {
  googleAuthCallback,
  clientLogin,
} = require("../controllers/AuthController");

router.get(
  "/v1/google",
  passport.authenticate("google", {
    scope: ["profile", "email"],
    prompt: "select_account",
  })
);

router.get(
  "/v1/google/callback",
  passport.authenticate("google", {
    session: false,
  }),
  googleAuthCallback
);

router.post("/client/login", clientLogin);

module.exports = router;
