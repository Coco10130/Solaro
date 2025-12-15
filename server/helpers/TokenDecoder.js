const jwt = require("jsonwebtoken");
const secretKey = process.env.JWT_SECRET;

const tokenDecode = (jwtToken) => {
  try {
    if (!jwtToken || !jwtToken.startsWith("Bearer ")) {
      throw new Error("Invalid token format");
    }

    const authorizationHeader = jwtToken;
    const token = authorizationHeader.split(" ")[1];
    const decode = jwt.verify(token, secretKey);
    return { id: decode.id, role: decode.role };
  } catch (error) {
    return error;
  }
};

module.exports = tokenDecode;
