const { OAuth2Client } = require("google-auth-library");
const User = require("../models/userModel");
const axios = require("axios");
const { uploadImage } = require("../helpers/cloudinaryUploaderHelper");
const signToken = require("../helpers/signTokenHelper");

const client = new OAuth2Client(process.env.GOOGLE_ANDROID_CLIENT_ID);

exports.googleAndroidLogin = async (req, res) => {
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
        process.env.GOOGLE_CLIENT_ID,
      ],
    });

    const payload = ticket.getPayload();

    const { sub, email, name, picture, email_verified } = payload;

    if (!email_verified) {
      return res.status(401).json({ message: "Email not verified" });
    }

    let user = await User.findOne({
      auth_provider: "google",
      provider_user_id: sub,
    });

    if (!user) {
      let cloudinaryUrl = null;

      if (picture) {
        const response = await axios.get(picture, {
          responseType: "arraybuffer",
        });

        const buffer = Buffer.from(response.data, "binary");
        const uploadResult = await uploadImage(buffer, "profiles");
        cloudinaryUrl = uploadResult.url;
      }

      user = await User.create({
        auth_provider: "google",
        provider_user_id: sub,
        user_name: name,
        user_image: cloudinaryUrl,
        email,
      });
    }

    const token = signToken(user);

    return res.json({
      token,
      onboarding_completed: user.onboarding_completed === true,
    });
  } catch (error) {
    console.error("Google Android Login Error (Library):", error);
    return res.status(401).json({ message: "Invalid Google token" });
  }
};
