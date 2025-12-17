const passport = require("passport");
const GoogleStrategy = require("passport-google-oauth20").Strategy;
const User = require("../models/_UserModel.js");
const axios = require("axios");
const { uploadImage } = require("../helpers/CloudinaryUploader.js");

const callbackUrl =
  process.env.NODE_ENV === "production"
    ? process.env.PROD_GOOGLE_CALLBACK_URL
    : process.env.DEV_GOOGLE_CALLBACK_URL;

passport.use(
  new GoogleStrategy(
    {
      clientID: process.env.GOOGLE_CLIENT_ID,
      clientSecret: process.env.GOOGLE_CLIENT_SECRET,
      callbackURL: callbackUrl,
    },

    async (accessToken, refreshToken, profile, done) => {
      try {
        let user = await User.findOne({
          auth_provider: "google",
          provider_user_id: profile.id,
        });

        if (user) {
          return done(null, user);
        }

        const googleImageUrl =
          profile.photos && profile.photos.length > 0
            ? profile.photos[0].value
            : null;

        let cloudinaryUrl = null;

        if (googleImageUrl) {
          const response = await axios.get(googleImageUrl, {
            responseType: "arraybuffer",
          });

          const buffer = Buffer.from(response.data, "binary");

          const uploadResult = await uploadImage(buffer, "profiles");
          cloudinaryUrl = uploadResult.url;
        }

        const newUser = await User.create({
          auth_provider: "google",
          provider_user_id: profile.id,
          user_name: profile.displayName,
          user_image: cloudinaryUrl,
          email: profile.emails[0].value,
        });

        return done(null, newUser);
      } catch (error) {
        console.error(`Google OAuth Error: ${error}`);
        return done(error, null);
      }
    }
  )
);

passport.serializeUser((user, done) => done(null, user._id));

passport.deserializeUser(async (id, done) => {
  try {
    const user = await User.findById(id);
    done(null, user);
  } catch (err) {
    done(err, null);
  }
});
