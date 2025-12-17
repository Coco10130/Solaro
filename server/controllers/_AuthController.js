const User = require("../models/_UserModel");
const signToken = require("../helpers/_signToken");

const { comparePassword } = require("../helpers/_AuthenticationHelper");

// Client login for (testing purposes)
const clientLogin = async (req, res) => {
  try {
    const { email, password } = req.body;

    if (!email) {
      return res.status(400).json({ errorMessage: "Please provide an email." });
    }

    if (!password) {
      return res
        .status(400)
        .json({ errorMessage: "Please provide a password." });
    }

    const user = await User.findOne({ email });

    if (!user) {
      return res.status(404).json({ errorMessage: "User not found." });
    }

    const match = await comparePassword(password, user.password);
    if (!match) {
      return res.status(400).json({ errorMessage: "Invalid credentials." });
    }

    const token = signToken(user);

    return res.status(200).json({ token });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

const googleAuthCallback = (req, res) => {
  if (!req.user) {
    return res.status(401).json({ errorMessage: "Authentication failed" });
  }

  const token = signToken(req.user);

  res.status(200).json({ token, user: req.user });
};

module.exports = {
  googleAuthCallback,
  clientLogin,
};
