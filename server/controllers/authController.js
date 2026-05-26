const User = require("../models/userModel");
const signToken = require("../helpers/signTokenHelper");
const { OAuth2Client } = require("google-auth-library");
const axios = require("axios");
const { uploadImage } = require("../helpers/cloudinaryUploaderHelper");
const { sendOtp, verifyOtp } = require("../helpers/otpHelper");
const {
  comparePassword,
  hashPassword,
} = require("../helpers/authenticationHelper");
const HttpError = require("../utils/httpErrorUtil");

const client = new OAuth2Client(process.env.GOOGLE_ANDROID_CLIENT_ID);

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
      `&onboarding_completed=${onboardingCompleted}`,
  );
};

const googleAndroidLogin = async (req, res) => {
  try {
    const { idToken } = req.body;

    console.log(idToken);

    if (!idToken) {
      return res.status(400).json({ message: "Missing idToken" });
    }

    const ticket = await client.verifyIdToken({
      idToken,
      audience: [
        process.env.GOOGLE_ANDROID_CLIENT_ID,
        process.env.GOOGLE_IOS_CLIENT_ID,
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
    console.error("Google Android Login Error (controller: login):", error);
    return res.status(500).json({ errorMessage: "Invalid Google token" });
  }
};

const googleAndroidRegister = async (req, res) => {
  try {
    const { idToken } = req.body;
    console.log(idToken);

    if (!idToken) {
      return res.status(400).json({ message: "Missing idToken" });
    }

    const ticket = await client.verifyIdToken({
      idToken,
      audience: [
        process.env.GOOGLE_ANDROID_CLIENT_ID,
        process.env.GOOGLE_IOS_CLIENT_ID,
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
      full_name: name,
      email,
      user_image: cloudinaryUrl,
    });

    const token = signToken(newUser);

    return res.json({
      token,
    });
  } catch (error) {
    console.error("Google Android Login Error (controller: register):", error);
    return res.status(500).json({ message: "Invalid Google token" });
  }
};

const emailOtp = async (req, res) => {
  try {
    const { email } = req.body;

    if (!email) {
      return res.status(400).json({
        success: false,
        errorMessage: "Email is required",
      });
    }

    // Email format validation
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
      return res.status(400).json({
        success: false,
        errorMessage: "Invalid email format",
      });
    }

    const existingEmail = await User.findOne({ email });

    if (existingEmail) {
      return res.status(400).json({
        success: false,
        errorMessage: "Email already in use",
      });
    }

    const hash = await sendOtp({
      email: email,
      subject: "Your Solaro Verification Code",
    });

    return res.status(200).json({
      message: "OTP sent successfully. Please check your email.",
      hash: hash,
    });
  } catch (error) {
    console.error("Error in emailOtp controller:", error);

    return res.status(500).json({
      success: false,
      errorMessage: "Failed to send OTP. Please try again later.",
      ...(process.env.NODE_ENV === "development" && { debug: error.message }),
    });
  }
};

const verifyOTP = async (req, res) => {
  try {
    const { email, otp, hash } = req.body;

    if (!email) throw new HttpError("Email not found.", 400);

    if (!otp || !hash) throw new HttpError("Otp or hash not found.", 400);

    await verifyOtp(req.body, (error) => {
      if (error) throw new HttpError(error.message, 400);
    });

    return res.status(200).json({ message: "Otp verified successfully." });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const register = async (req, res) => {
  try {
    const { email, password, confirmPassword, fullName } = req.body;

    if (!email) throw new HttpError("No email provided.", 400);
    if (!fullName) throw new HttpError("No full name provided.", 400);
    if (!password || !confirmPassword)
      throw new HttpError("No password provided.", 400);

    if (password !== confirmPassword)
      throw new HttpError("Password not match", 400);

    if (password.length < 8)
      throw new HttpError(
        "Password should be at least 8 characters long.",
        400,
      );

    const user = await User.findOne({ email }).lean();
    if (user) throw new HttpError("Email already exists.", 409);

    const hashedPassword = await hashPassword(password);

    const userData = {
      full_name: fullName,
      email,
      password: hashedPassword,
      auth_provider: undefined,
      provider_user_id: undefined,
    };

    await User.create(userData);

    return res.status(200).json({ message: "User registered successfully." });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  googleAuthCallback,
  clientLogin,
  googleAndroidLogin,
  googleAndroidRegister,
  emailOtp,
  verifyOTP,
  register,
};
