const User = require("../models/UserModel");
const signToken = require("../helpers/SignToken");

const googleAuthCallback = (req, res) => {
  //   console.log(req);
  if (!req.user) {
    return res.status(401).json({ errorMessage: "Authentication failed" });
  }

  const token = signToken(req.user);

  res.status(200).json({ token, user: req.user });
};

module.exports = {
  googleAuthCallback,
};
