const rateLimit = require("express-rate-limit");

const parsePositiveInteger = (value, fallback) => {
  const parsedValue = Number.parseInt(value, 10);

  if (Number.isNaN(parsedValue) || parsedValue <= 0) {
    return fallback;
  }

  return parsedValue;
};

const windowMinutes = parsePositiveInteger(process.env.RATE_LIMIT_WINDOW_MINUTES, 15);
const maxRequests = parsePositiveInteger(process.env.RATE_LIMIT_MAX_REQUESTS, 100);
const authWindowMinutes = parsePositiveInteger(
  process.env.AUTH_RATE_LIMIT_WINDOW_MINUTES,
  15,
);
const authMaxRequests = parsePositiveInteger(
  process.env.AUTH_RATE_LIMIT_MAX_REQUESTS,
  10,
);

const apiRateLimiter = rateLimit({
  windowMs: windowMinutes * 60 * 1000,
  limit: maxRequests,
  standardHeaders: "draft-8",
  legacyHeaders: false,
  message: {
    success: false,
    message: "Too many requests. Please try again later.",
  },
});

const authRateLimiter = rateLimit({
  windowMs: authWindowMinutes * 60 * 1000,
  limit: authMaxRequests,
  standardHeaders: "draft-8",
  legacyHeaders: false,
  message: {
    success: false,
    message: "Too many authentication requests. Please try again later.",
  },
});

module.exports = {
  apiRateLimiter,
  authRateLimiter,
};
