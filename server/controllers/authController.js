const User = require("../models/userModel");
const signToken = require("../helpers/signToken");
const { OAuth2Client } = require("google-auth-library");
const axios = require("axios");
const { uploadImage } = require("../helpers/cloudinaryUploader");

const { comparePassword } = require("../helpers/authenticationHelper");

const client = new OAuth2Client(process.env.GOOGLE_ANDROID_CLIENT_ID);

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

  const onboardingCompleted = req.user.onboarding_completed === true;

  return res.redirect(
    `solaro://creating-account` +
      `?token=${token}` +
      `&onboarding_completed=${onboardingCompleted}`
  );
};

const googleAndroidLogin = async (req, res) => {
  try {
    const { idToken } = req.body;

    if (!idToken) {
      return res.status(400).json({ message: "Missing idToken" });
    }

    const ticket = await client.verifyIdToken({
      idToken,
      audience: [
        process.env.GOOGLE_ANDROID_CLIENT_ID,
        process.env.GOOGLE_CLIENT_ID,
      ],
    });

    const payload = ticket.getPayload();

    const { sub, email_verified } = payload;

    if (!email_verified) {
      return res.status(401).json({ message: "Google email not verified" });
    }

    let user = await User.findOne({
      auth_provider: "google",
      provider_user_id: sub,
    });

    if (!user) {
      return res.status(404).json({ errorMessage: "User not found." });
    }

    const token = signToken(user);

    return res.json({
      token,
    });
  } catch (error) {
    console.error("Google Android Login Error (controller):", error);
    return res.status(500).json({ message: "Invalid Google token" });
  }
};

const googleAndroidRegister = async (req, res) => {
  try {
    const { idToken } = req.body;

    if (!idToken) {
      return res.status(400).json({ message: "Missing idToken" });
    }

    const ticket = await client.verifyIdToken({
      idToken,
      audience: [
        process.env.GOOGLE_ANDROID_CLIENT_ID,
        process.env.GOOGLE_CLIENT_ID,
      ],
    });

    const payload = ticket.getPayload();

    const { sub, email, name, picture, email_verified } = payload;

    if (!email_verified) {
      return res.status(401).json({ message: "Google email not verified" });
    }

    const user = await User.findOne({
      auth_provider: "google",
      provider_user_id: sub,
    });

    if (user) {
      return res.status(400).json({ errorMessage: "User already exists" });
    }

    let cloudinaryUrl = null;

    if (picture) {
      const response = await axios.get(picture, {
        responseType: "arraybuffer",
      });

      const buffer = Buffer.from(response.data, "binary");
      const uploadResult = await uploadImage(buffer, "profiles");
      cloudinaryUrl = uploadResult.url;
    }

    const newUser = await User.create({
      auth_provider: "google",
      provider_user_id: sub,
      user_name: name,
      email,
      user_image: cloudinaryUrl,
    });

    const token = signToken(newUser);

    return res.json({
      token,
<<<<<<< HEAD
=======
      onboarding_completed: newUser.onboarding_completed === true,
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
    });
  } catch (error) {
    console.error("Google Android Login Error:", error);
    return res.status(500).json({ message: "Invalid Google token" });
  }
};

module.exports = {
  googleAuthCallback,
  clientLogin,
  googleAndroidLogin,
  googleAndroidRegister,
};
