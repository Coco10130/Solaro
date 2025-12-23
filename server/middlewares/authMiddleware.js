const jwt = require("jsonwebtoken");
const User = require("../models/userModel");

const clientAuthMiddleware = async (req, res, next) => {
  try {
    const authorizationHeader = req.headers.authorization;

    if (authorizationHeader) {
      const token = authorizationHeader.split(" ")[1];

      const decoded = jwt.verify(token, process.env.JWT_SECRET);

      // Use decoded.id (not _id)
      const userId = decoded.id;

      req.user = await User.findOne({ _id: userId, role: "user" });
      next();
    } else {
      return res
        .status(404)
        .json({ errorMessage: "Authorization token required" });
    }
  } catch (error) {
    return res
      .status(401)
      .json({ errorMessage: "Invalid authorization token" });
  }
};

const adminAuthMiddleware = async (req, res, next) => {
  try {
    const authorizationHeader = req.headers.authorization;

    if (authorizationHeader) {
      const token = authorizationHeader.split(" ")[1];

      const { _id } = jwt.verify(token, process.env.JWT_SECRET);

      req.user = await User.findOne({ _id, role: "admin" });
      next();
    } else {
      return res
        .status(404)
        .json({ errorMessage: "Authorization token required" });
    }
  } catch (error) {
    return res
      .status(401)
      .json({ errorMessage: "Invalid authorization token" });
  }
};

module.exports = { clientAuthMiddleware, adminAuthMiddleware };
