const jwt = require("jsonwebtoken");
const secretKey = process.env.JWT_SECRET;

const tokenDecode = (token) => {
  try {
    if (!token) {
      throw new Error("No token provided.");
    }

    const decoded = jwt.verify(token, secretKey);
    return { id: decoded._id || decoded.id, role: decoded.role };
  } catch (error) {
    throw new Error("Invalid or expired token.");
  }
};

module.exports = tokenDecode;
