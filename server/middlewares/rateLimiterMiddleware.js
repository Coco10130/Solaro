const rateLimit = require("express-rate-limit");
const jwt = require("jsonwebtoken");

const { ipKeyGenerator } = rateLimit;

const parsePositiveInteger = (value, fallback) => {
  const parsedValue = Number.parseInt(value, 10);

  if (Number.isNaN(parsedValue) || parsedValue <= 0) {
    return fallback;
  }

  return parsedValue;
};

const windowMinutes = parsePositiveInteger(
  process.env.RATE_LIMIT_WINDOW_MINUTES,
  15,
);
const maxRequests = parsePositiveInteger(
  process.env.RATE_LIMIT_MAX_REQUESTS,
  100,
);

const subscriptionMaxRequests = parsePositiveInteger(
  process.env.RATE_LIMIT_SUBSCRIPTION_MAX_REQUEST,
  5,
);
const subscriptionWindowMinutes = parsePositiveInteger(
  process.env.RATE_LIMIT_SUBSCRIPTION_WINDOW_MINUTES,
  15,
);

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
    errorMessage: "Too many requests. Please try again later.",
  },
});

const authRateLimiter = rateLimit({
  windowMs: authWindowMinutes * 60 * 1000,
  limit: authMaxRequests,
  standardHeaders: "draft-8",
  legacyHeaders: false,
  message: {
    success: false,
    errorMessage: "Too many authentication requests. Please try again later.",
  },
});

const getSubscriptionRateLimitKey = (req) => {
  const authorizationHeader = req.headers.authorization;
  const fallbackKey = `ip:${ipKeyGenerator(req.ip)}`;

  if (!authorizationHeader?.startsWith("Bearer ")) {
    return fallbackKey;
  }

  try {
    const token = authorizationHeader.split(" ")[1];
    const decoded = jwt.verify(token, process.env.JWT_SECRET);

    return decoded?.id ? `user:${decoded.id}` : fallbackKey;
  } catch (error) {
    return fallbackKey;
  }
};

const subscriptionLimiter = rateLimit({
  windowMs: subscriptionWindowMinutes * 60 * 1000,
  limit: subscriptionMaxRequests,
  keyGenerator: getSubscriptionRateLimitKey,
  standardHeaders: "draft-8",
  legacyHeaders: false,
  message: {
    success: false,
    errorMessage: "Too many subscription requests. Please try again later.",
  },
});

module.exports = {
  apiRateLimiter,
  authRateLimiter,
  subscriptionLimiter,
};
