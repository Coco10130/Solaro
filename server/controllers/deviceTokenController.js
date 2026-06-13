const tokenDecode = require("../helpers/tokenDecoderHelper");
const {
  deactivateDeviceToken,
  registerDeviceToken,
} = require("../services/deviceTokenService");
const HttpError = require("../utils/httpErrorUtil");

const VALID_PLATFORMS = ["android", "ios"];

const getUserIdFromRequest = (req) => {
  const userToken = tokenDecode(req.headers.authorization);

  if (!userToken.id) {
    throw new HttpError("Invalid authorization token", 401);
  }

  return userToken.id;
};

const registerNotificationToken = async (req, res) => {
  try {
    const userId = getUserIdFromRequest(req);
    const { token, platform } = req.body;

    if (!token || typeof token !== "string") {
      throw new HttpError("Device token is required.", 400);
    }

    if (!VALID_PLATFORMS.includes(platform)) {
      throw new HttpError("Platform must be android or ios.", 400);
    }

    const deviceToken = await registerDeviceToken({
      userId,
      token: token.trim(),
      platform,
    });

    return res.status(200).json({
      success: true,
      data: deviceToken,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

const removeNotificationToken = async (req, res) => {
  try {
    const userId = getUserIdFromRequest(req);
    const { token } = req.body;

    if (!token || typeof token !== "string") {
      throw new HttpError("Device token is required.", 400);
    }

    await deactivateDeviceToken({
      userId,
      token: token.trim(),
    });

    return res.status(200).json({
      success: true,
      message: "Device token removed.",
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }

    return res.status(500).json({ serverError: error.message });
  }
};

module.exports = {
  registerNotificationToken,
  removeNotificationToken,
};
