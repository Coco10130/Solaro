const User = require("../models/userModel");
const Goals = require("../models/goalsModel");
const UserDetails = require("../models/userDetailsModel");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const withTransaction = require("../utils/withTransaction");
const HttpError = require("../utils/httpErrorUtil");
const { DateTime } = require("luxon");
const astroService = require("../services/astroService");

// Update user profile (flexible partial updates)
const updateProfile = async (req, res) => {
  try {
    const result = await withTransaction(async (session) => {
      const userToken = tokenDecode(req.headers.authorization);
      const userId = userToken.id;

      const {
        // User model fields
        userName,
        // UserDetails model fields
        birthDate,
        birthTime,
        birthPlace,
        timezone,
        lon,
        lat,
        gender,
        relationshipStatus,
      } = req.body;

      // Check if user exists
      const user = await User.findById(userId).session(session);
      if (!user) {
        throw new HttpError("User not found", 404);
      }

      // Check if user details exist
      const userDetails = await UserDetails.findOne({
        user_id: userId,
      }).session(session);
      if (!userDetails) {
        throw new HttpError(
          "User details not found. Please complete onboarding first.",
          404,
        );
      }

      // Build update objects (only include fields that are provided)
      const userUpdate = {};
      const userDetailsUpdate = {};

      // ============ USER MODEL UPDATES ============

      // Username validation and update
      if (userName !== undefined) {
        if (!userName) {
          throw new HttpError("Username cannot be empty", 400);
        }

        // Validation: Minimum and maximum length
        if (userName.length < 3) {
          throw new HttpError("Username must be at least 3 characters", 400);
        }

        if (userName.length > 20) {
          throw new HttpError("Username must not exceed 20 characters", 400);
        }

        // Validation: Only allow letters, numbers, underscores, and dots
        const usernameRegex = /^[a-zA-Z0-9_.]+$/;
        if (!usernameRegex.test(userName)) {
          throw new HttpError(
            "Username can only contain letters, numbers, underscores, and dots",
            400,
          );
        }

        // Validation: Cannot start or end with underscore or dot
        if (/^[_.]|[_.]$/.test(userName)) {
          throw new HttpError(
            "Username cannot start or end with underscore or dot",
            400,
          );
        }

        // Validation: No consecutive underscores or dots
        if (/[_.]{2,}/.test(userName)) {
          throw new HttpError(
            "Username cannot have consecutive underscores or dots",
            400,
          );
        }

        // Check if username is already taken
        const existingUser = await User.findOne({
          user_name: userName.toLowerCase(),
          _id: { $ne: userId },
        }).session(session);

        if (existingUser) {
          throw new HttpError("Username is already taken", 400);
        }

        userUpdate.user_name = userName.toLowerCase();
      }

      // ============ USER DETAILS MODEL UPDATES ============

      // Gender update
      if (gender !== undefined) {
        const validGenders = [
          "male",
          "female",
          "prefer not to say",
          "transgender",
        ];
        if (!validGenders.includes(gender.toLowerCase())) {
          throw new HttpError(
            `Invalid gender. Must be one of: ${validGenders.join(", ")}`,
            400,
          );
        }
        userDetailsUpdate.gender = gender.toLowerCase();
      }

      // Relationship status update
      if (relationshipStatus !== undefined) {
        const validStatuses = [
          "single",
          "in a relationship",
          "cohabitants",
          "complicated",
          "married",
          "separated",
          "engaged",
          "divorced",
          "widowed",
        ];
        if (!validStatuses.includes(relationshipStatus.toLowerCase())) {
          throw new HttpError(
            `Invalid relationship status. Must be one of: ${validStatuses.join(
              ", ",
            )}`,
            400,
          );
        }
        userDetailsUpdate.relationship_status =
          relationshipStatus.toLowerCase();
      }

      // Birth date/time update (requires birthDate, birthTime, and timezone together)
      if (birthDate !== undefined || birthTime !== undefined) {
        // If updating birth date/time, require all three fields
        if (!birthDate || !birthTime || !timezone) {
          throw new HttpError(
            "Birth date, birth time, and timezone are all required when updating birth date/time",
            400,
          );
        }

        const birthDateTimeLocal = DateTime.fromISO(
          `${birthDate}T${birthTime ? birthTime : "00:00:00"}`,
          {
            zone: timezone,
          },
        );

        if (!birthDateTimeLocal.isValid) {
          throw new HttpError("Invalid birth date or time", 400);
        }

        const birthDateLocalISO = birthDateTimeLocal.toISO({
          suppressMilliseconds: true,
          includeOffset: false,
        });

        // Get updated zodiac sign
        const response = await astroService.zodiacSign(birthDate);

        userDetailsUpdate.birth_date = birthDateLocalISO;
        userDetailsUpdate.zodiac_sign = response.zodiac_sign.toLowerCase();

        // Update timezone in birth_place if it exists
        if (userDetails.birth_place) {
          userDetailsUpdate.birth_place = {
            ...userDetails.birth_place.toObject(),
            timezone,
          };
        }
      }

      // Birth place update (requires birthPlace, lon, lat, and timezone together)
      if (birthPlace !== undefined || lon !== undefined || lat !== undefined) {
        // If updating birth place, require all fields
        if (
          !birthPlace ||
          lon === undefined ||
          lat === undefined ||
          !timezone
        ) {
          throw new HttpError(
            "Birth place, longitude, latitude, and timezone are all required when updating birth place",
            400,
          );
        }

        userDetailsUpdate.birth_place = {
          name: birthPlace,
          lon,
          lat,
          timezone,
        };
      }

      // Check if there's anything to update
      const hasUserUpdates = Object.keys(userUpdate).length > 0;
      const hasUserDetailsUpdates = Object.keys(userDetailsUpdate).length > 0;

      if (!hasUserUpdates && !hasUserDetailsUpdates) {
        throw new HttpError("No valid fields provided for update", 400);
      }

      // Perform updates
      let updatedUser = user;
      let updatedUserDetails = userDetails;

      if (hasUserUpdates) {
        updatedUser = await User.findByIdAndUpdate(userId, userUpdate, {
          new: true,
          session,
        }).select("-password");
      }

      if (hasUserDetailsUpdates) {
        updatedUserDetails = await UserDetails.findOneAndUpdate(
          { user_id: userId },
          userDetailsUpdate,
          { new: true, session },
        );
      }

      return {
        message: "Profile updated successfully",
        data: {
          user: updatedUser,
          userDetails: updatedUserDetails,
        },
      };
    });

    return res.status(200).json(result);
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

// Create user info (onboarding)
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

      const user = await User.findById(userId);

      const userDetails = await UserDetails.findOne({
        user_id: userId,
      });

      if (userDetails) throw new HttpError("User details already exists", 400);

      //! VALIDATIONS
      if (!user) throw new HttpError("User not found", 404);

      // Validate required fields first
      if (!birthDate) throw new HttpError("Birth date is required", 400);
      if (!timezone) throw new HttpError("Timezone is required", 400);
      if (!birthPlace) throw new HttpError("Birth place is required", 400);
      if (!gender) throw new HttpError("Gender is required", 400);
      if (!relationshipStatus)
        throw new HttpError("Relationship status is required", 400);
      if (!lon) throw new HttpError("Longitude is required", 400);
      if (!lat) throw new HttpError("Latitude is required", 400);
      if (!userName) throw new HttpError("Username is required", 400);
      if (!interests) throw new HttpError("Interest is required", 400);
      if (!Array.isArray(goalsLists) || goalsLists.length === 0) {
        throw new HttpError("Goal/s is required", 400);
      }

      // Extract date only
      const dateOnly = birthDate.includes("T")
        ? birthDate.split("T")[0]
        : birthDate;

      const dateRegex = /^\d{4}-\d{2}-\d{2}$/;
      if (!dateRegex.test(dateOnly)) {
        throw new HttpError(
          "Invalid birth date format. Expected: YYYY-MM-DD",
          400,
        );
      }

      // Validate timezone
      const testDateTime = DateTime.local().setZone(timezone);
      if (!testDateTime.isValid) {
        throw new HttpError(`Invalid timezone: ${timezone}`, 400);
      }

      // Create midnight in user's timezone
      let birthDateTimeLocal;

      if (birthTime && typeof birthTime === "string" && birthTime.trim()) {
        // User provided birth time - use it
        const trimmedTime = birthTime.trim();
        let timeToUse;

        // Add seconds if not provided (e.g., "14:30" -> "14:30:00")
        if (trimmedTime.match(/^\d{2}:\d{2}$/)) {
          timeToUse = `${trimmedTime}:00`;
        } else if (trimmedTime.match(/^\d{2}:\d{2}:\d{2}$/)) {
          timeToUse = trimmedTime;
        } else {
          throw new HttpError(
            "Invalid birth time format. Expected: HH:MM or HH:MM:SS",
            400,
          );
        }

        birthDateTimeLocal = DateTime.fromISO(`${dateOnly}T${timeToUse}`, {
          zone: timezone,
        });
      } else {
        // No birth time provided - use midnight (start of day) in user's timezone
        const [year, month, day] = dateOnly.split("-").map(Number);

        birthDateTimeLocal = DateTime.fromObject(
          {
            year,
            month,
            day,
            hour: 0,
            minute: 0,
            second: 0,
            millisecond: 0,
          },
          { zone: timezone },
        );
      }

      if (!birthDateTimeLocal.isValid) {
        console.error("[ERROR] DateTime creation failed:", {
          dateOnly,
          birthTime,
          timezone,
          reason: birthDateTimeLocal.invalidReason,
          explanation: birthDateTimeLocal.invalidExplanation,
        });

        throw new HttpError(
          `Invalid birth date or time: ${birthDateTimeLocal.invalidReason || "Unknown error"}`,
          400,
        );
      }

      // Store as ISO string with timezone offset
      const birthDateLocalISO = birthDateTimeLocal.toISO({
        suppressMilliseconds: true,
      });

      console.log("[DEBUG] Birth DateTime Info:", {
        input: { birthDate, birthTime, timezone },
        parsed: {
          dateOnly,
          localTime: birthDateTimeLocal.toISO(),
          offset: birthDateTimeLocal.offsetNameShort,
          stored: birthDateLocalISO,
        },
      });

      const response = await astroService.zodiacSign(dateOnly);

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
        relationship_status: relationshipStatus,
        zodiac_sign: response.zodiac_sign.toLowerCase(),
        has_birth_time: !!(birthTime && birthTime.trim()),
      };

      await User.findByIdAndUpdate(
        userId,
        { user_name: userName },
        { session },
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

// Get user profile
const getProfile = async (req, res) => {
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
  getProfile,
};
