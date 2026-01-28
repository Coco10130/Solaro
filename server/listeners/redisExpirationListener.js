const { redisSubscriber } = require("../lib/redis");
const { deleteImages } = require("../helpers/cloudinaryUploaderHelper");
const {
  getImagePublicIds,
  CACHE_PREFIX,
} = require("../services/compatibilityCache");

const initExpirationListener = async () => {
  await redisSubscriber.pSubscribe(
    "__keyevent@0__:expired",
    async (expiredKey) => {
      try {
        if (!expiredKey.startsWith(CACHE_PREFIX)) return;

        console.log(`Compatibility cache expired: ${expiredKey}`);

        const publicIds = await getImagePublicIds(expiredKey);

        if (publicIds && publicIds.length > 0) {
          await deleteImages(publicIds);
          console.log(`Cleaned up temp images for: ${expiredKey}`);
        }
      } catch (error) {
        console.error("Error handling expiration:", error);
      }
    },
  );

  console.log("Redis expiration listener initialized");
};

module.exports = { initExpirationListener };
