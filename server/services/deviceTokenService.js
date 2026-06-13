const DeviceToken = require("../models/deviceTokenModel");

const registerDeviceToken = async ({ userId, token, platform }) =>
  DeviceToken.findOneAndUpdate(
    { token },
    {
      user_id: userId,
      token,
      platform,
      is_active: true,
      last_seen_at: new Date(),
    },
    {
      new: true,
      upsert: true,
      setDefaultsOnInsert: true,
    },
  );

const deactivateDeviceToken = async ({ userId, token }) =>
  DeviceToken.findOneAndUpdate(
    { user_id: userId, token },
    {
      is_active: false,
      last_seen_at: new Date(),
    },
    {
      new: true,
    },
  );

const deactivateTokens = async (tokens) => {
  if (!tokens.length) return;

  await DeviceToken.updateMany(
    { token: { $in: tokens } },
    {
      is_active: false,
      last_seen_at: new Date(),
    },
  );
};

const getActiveTokensByUserId = async (userId) =>
  DeviceToken.find({
    user_id: userId,
    is_active: true,
  }).lean();

module.exports = {
  deactivateDeviceToken,
  deactivateTokens,
  getActiveTokensByUserId,
  registerDeviceToken,
};
