const User = require("../models/userModel");
const signToken = require("../helpers/signToken");

const { comparePassword } = require("../helpers/authenticationHelper");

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
    return res.redirect("solaro://auth/callback?error=auth_failed");
  }

  const token = signToken(req.user);

  // OPTIONAL: onboarding flag
  const onboardingCompleted = req.user.onboarding_completed === true;

  return res.redirect(
    `solaro://creating-account` +
      `?token=${token}` +
      `&onboarding_completed=${onboardingCompleted}`
  );
};

module.exports = {
  googleAuthCallback,
  clientLogin,
};
