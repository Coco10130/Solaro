const jwt = require("jsonwebtoken");
const User = require("../models/userModel");

const extractToken = (req) => {
  const authorizationHeader = req.headers.authorization;
  return authorizationHeader ? authorizationHeader.split(" ")[1] : null;
};

const handleTokenError = (res, error) => {
  if (error.name === "TokenExpiredError") {
    return res.status(401).json({
      errorMessage: "Token has expired",
      isTokenExpired: true,
    });
  }

  return res.status(401).json({
    errorMessage: "Invalid authorization token",
    isTokenExpired: false,
  });
};

const clientAuthMiddleware = async (req, res, next) => {
  try {
    const token = extractToken(req);

    if (!token) {
      return res.status(401).json({
        errorMessage: "Authorization token required",
        isTokenExpired: false,
      });
    }

    const decoded = jwt.verify(token, process.env.JWT_SECRET);

    req.user = await User.findOne({ _id: decoded.id, role: "user" });

    if (!req.user) {
      return res.status(403).json({
        errorMessage: "User not found or unauthorized",
        isTokenExpired: false,
      });
    }

    next();
  } catch (error) {
    return handleTokenError(res, error);
  }
};

const adminAuthMiddleware = async (req, res, next) => {
  try {
    const token = extractToken(req);

    if (!token) {
      return res.status(401).json({
        errorMessage: "Authorization token required",
        isTokenExpired: false,
      });
    }

    const { _id } = jwt.verify(token, process.env.JWT_SECRET);

    req.user = await User.findOne({ _id, role: "admin" });

    if (!req.user) {
      return res.status(403).json({
        errorMessage: "Admin not found or unauthorized",
        isTokenExpired: false,
      });
    }

    next();
  } catch (error) {
    return handleTokenError(res, error);
  }
};

module.exports = { clientAuthMiddleware, adminAuthMiddleware };
