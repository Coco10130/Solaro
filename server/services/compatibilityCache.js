const { redisClient } = require("../lib/redis");
const crypto = require("crypto");

const CACHE_PREFIX = "compatibility:";
const CACHE_TTL = 3600; // 1 hour

function generateResultId() {
  return crypto.randomUUID();
}

async function cacheCompatibilityResult(userId, data) {
  const resultId = generateResultId();
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  await redisClient.set(key, JSON.stringify(data), { EX: CACHE_TTL });

  return resultId;
}

async function getCachedCompatibility(userId, resultId) {
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  const cached = await redisClient.get(key);
  return cached ? JSON.parse(cached) : null;
}

async function getAllCachedCompatibility(userId) {
  const pattern = `${CACHE_PREFIX}${userId}:*`;
  const keys = await client.keys(pattern);

  if (keys.length === 0) return [];

  const results = await Promise.all(
    keys.map(async (key) => {
      const resultId = key.split(":").pop();
      const data = await redisClient.get(key);
      return {
        resultId,
        ...JSON.parse(data),
      };
    })
  );

  return results;
}

async function deleteCachedCompatibility(userId, resultId) {
  const key = `${CACHE_PREFIX}${userId}:${resultId}`;
  await redisClient.del(key);
}

async function deleteAllCachedCompatibility(userId) {
  const pattern = `${CACHE_PREFIX}${userId}:*`;
  const keys = await redisClient.keys(pattern);

  if (keys.length > 0) {
    await redisClient.del(keys);
  }
}

module.exports = {
  cacheCompatibilityResult,
  getCachedCompatibility,
  getAllCachedCompatibility,
  deleteCachedCompatibility,
  deleteAllCachedCompatibility,
};
