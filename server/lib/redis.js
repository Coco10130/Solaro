const { createClient } = require("redis");

const baseConfig = {
  username: "default",
  password: process.env.REDIS_PASSWORD,
  socket: {
    host: process.env.REDIS_HOST,
    port: process.env.REDIS_PORT,
  },
};

// Normal Redis client (GET/SET/etc)
const redisClient = createClient(baseConfig);

// Dedicated subscriber client
const redisSubscriber = createClient(baseConfig);

redisClient.on("error", (err) => console.error("Redis Client Error:", err));

redisSubscriber.on("error", (err) =>
  console.error("Redis Subscriber Error:", err)
);

async function connectRedis() {
  if (!redisClient.isOpen) await redisClient.connect();
  if (!redisSubscriber.isOpen) await redisSubscriber.connect();
}

module.exports = {
  redisClient,
  redisSubscriber,
  connectRedis,
};
