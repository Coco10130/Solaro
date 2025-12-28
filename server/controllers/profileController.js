const User = require("../models/userModel");
const Goals = require("../models/goalsModel");
const UserDetails = require("../models/userDetails");
const tokenDecode = require("../helpers/tokenDecoder");
const withTransaction = require("../utils/withTransaction");
const HttpError = require("../utils/httpError");
const { DateTime } = require("luxon");
const astroService = require("../services/astroService");

const updateProfile = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;

      const { userName } = req.body;

      if (!userName) {
        throw new HttpError("Username is required", 400);
      }

      // Optional: Check if username is already taken
      const existingUser = await User.findOne({
        user_name: userName,
        _id: { $ne: userId },
      }).session(session);

      if (existingUser) {
        throw new HttpError("Username is already taken", 400);
      }

      const user = await User.findByIdAndUpdate(
        userId,
        { user_name: userName },
        { new: true, session }
      ).select("-password");

      if (!user) {
        throw new HttpError("User not found", 404);
      }

      return { message: "Profile updated successfully", data: user };
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

// Create user info
const createUserInfo = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;

      const {
        goalsLists,
        interests,
        birthDate,
        birthTime,
        birthPlace,
        timezone,
        userName,
        lon,
        lat,
        gender,
        relationshipStatus,
      } = req.body;

      console.log(req.body);

      const user = await User.findById(userId);

      const userDetails = await UserDetails.findOne({
        // Fix: should be UserDetails, not User
        user_id: userId,
      });

      if (userDetails) throw new HttpError("User details exists", 400);

      //! VALIDATIONS
      if (!user) throw new HttpError("User not found", 404);

      const birthDateTimeLocal = DateTime.fromISO(`${birthDate}T${birthTime}`, {
        zone: timezone,
      });

      if (!birthDateTimeLocal.isValid) {
        throw new HttpError("Invalid birth date or time.", 400);
      }

      const birthDateLocalISO = birthDateTimeLocal.toISO({
        suppressMilliseconds: true,
        includeOffset: false,
      });

      if (!birthPlace) throw new HttpError("Birth place is required", 400);
      if (!gender) throw new HttpError("Gender is required", 400);
      if (!relationshipStatus)
        throw new HttpError("Relationship status is required", 400); // Add validation
      if (!lon) throw new HttpError("Longitude is required", 400);
      if (!lat) throw new HttpError("Latitude is required", 400);
      if (!userName) throw new HttpError("Username is required", 400);
      if (!interests) throw new HttpError("Interest is required", 400);
      if (!Array.isArray(goalsLists) || goalsLists.length === 0) {
        throw new HttpError("Goal/s is required", 400);
      }

      // Optional: Check if username is already taken, uncomment this if needed
      // const existingUserName = await User.findOne({ userName });

      // if (existingUserName) throw new HttpError("Username already taken", 400);

      const response = await astroService.zodiacSign(birthDate);

      const birth_place = {
        name: birthPlace,
        lon,
        lat,
        timezone,
      };

      const newGoalsDetails = {
        user_id: userId,
        goals_lists: goalsLists,
        interests,
      };

      const newUserDetails = {
        user_id: userId,
        birth_date: birthDateLocalISO,
        birth_place,
        gender,
        relationshipStatus, // Add this
        zodiac_sign: response.zodiac_sign.toLowerCase(),
      };

      await User.findByIdAndUpdate(
        userId,
        { user_name: userName },
        { session }
      );
      await Goals.create([newGoalsDetails], { session });
      await UserDetails.create([newUserDetails], { session });

      return { message: "User info created successfully" };
    });

    return res.status(201).json(result);
  } catch (error) {
    console.log(error.message);
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

const getUserData = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    // Fetch the user
    const user = await User.findById(userId).select("-password").lean();
    if (!user) {
      return res.status(404).json({ errorMessage: "User not found" });
    }

    // Fetch userDetails
    const userDetails = await UserDetails.findOne({ user_id: user._id }).lean();

    return res.status(200).json({
      data: {
        ...user,
        user_details: userDetails || null,
      },
    });
  } catch (error) {
    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  updateProfile,
  createUserInfo,
  getUserData,
};
