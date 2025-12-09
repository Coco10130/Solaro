const passport = require("passport");
const User = require("../models/user");

const callbackUrl =
  process.env.NODE_ENV === "production"
    ? process.env.PROD_CALLBACK_URL
    : process.env.DEV_CALLBACK_URL;
