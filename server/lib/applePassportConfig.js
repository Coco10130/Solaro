const passport = require("passport");
const AppleStrategy = require("passport-apple");
const User = require("../models/userModel.js");
const axios = require("axios");
const { uploadImage } = require("../helpers/cloudinaryUploaderHelper.js");
const generateRandomUsername = require("../helpers/generateRandomUsernameHelper.js");

const callbackUrl =
  process.env.NODE === "production"
    ? process.env.PROD_APPLE_CALLBACK_URL
    : process.env.DEV_APPLE_CALLBACK_URL;

passport.use(
  new AppleStrategy(
    {
      clientID: process.env.APPLE_CLIENT_ID,
      teamID: process.env.APPLE_TEAM_ID,
      callbackURL: callbackUrl,
      keyID: process.env.APPLE_KEY_ID,
      privateKey: process.env.APPLE_PRIVATE_KEY.replace(/\\n/g, "\n"),
      passReqToCallback: true,
    },
    async (req, accessToken, refreshToken, idToken, profile, done) => {
      try {
        const appleUserId = profile.id;

        let user = await User.findOne({
          auth_provider: "apple",
          provider_user_id: appleUserId,
        });

        if (user) {
          return done(null, user);
        }

        let fullName = null;
        if (profile.name) {
          fullName = `${profile.name.firstName || ""} ${
            profile.name.lastName || ""
          }`.trim();
        }

        const newUser = await User.create({
          auth_provider: "apple",
          provider_user_id: appleUserId,
          user_Name: fullName || generateRandomUsername(),
          email,
          user_image: "https://placehold.co/100x100",
        });

        return done(null, newUser);
      } catch (error) {
        console.error("Apple OAuth Error:", error);
        return done(error, null);
      }
    },
  ),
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
