const { redisClient } = require("../lib/redis");
const crypto = require("crypto");

const CACHE_PREFIX = "compatibility:";
const IMAGE_PREFIX = "compatibility_images:";
const CACHE_TTL = 5;
const IMAGE_TTL = CACHE_TTL + 5; // Images key lives slightly longer

function generateResultId() {
  return crypto.randomUUID();
}

async function cacheCompatibilityResult(userId, data) {
  const resultId = generateResultId();
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  const imageKey = `${IMAGE_PREFIX}${userId}:${resultId}`;

  // Store main data (expires first)
  await redisClient.set(key, JSON.stringify(data), { EX: CACHE_TTL });

  // Store image public_ids (expires slightly later for cleanup)
  const imageData = {
    publicIds: [data.personA.public_id, data.personB.public_id],
  };
  await redisClient.set(imageKey, JSON.stringify(imageData), { EX: IMAGE_TTL });

  return resultId;
}

async function getCachedCompatibility(userId, resultId) {
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  const cached = await redisClient.get(key);
  return cached ? JSON.parse(cached) : null;
}

// Call this when user saves - prevents image deletion
async function markImagesAsPermanent(userId, resultId) {
  const imageKey = `${IMAGE_PREFIX}${userId}:${resultId}`;
  await redisClient.del(imageKey);
}

async function deleteCachedCompatibility(userId, resultId) {
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  await redisClient.del(key);
  // Note: Don't delete imageKey here if saving - it's already deleted by markImagesAsPermanent
}

async function getImagePublicIds(expiredKey) {
  // Extract userId and resultId from the expired main key
  // Key format: "compatibility:userId:resultId"
  const imageKey = expiredKey.replace(CACHE_PREFIX, IMAGE_PREFIX);
  const data = await redisClient.get(imageKey);

  if (data) {
    await redisClient.del(imageKey);
    return JSON.parse(data).publicIds;
  }

  return null;
}

module.exports = {
  cacheCompatibilityResult,
  getCachedCompatibility,
  deleteCachedCompatibility,
  markImagesAsPermanent,
  getImagePublicIds,
  CACHE_PREFIX,
  IMAGE_PREFIX,
};
