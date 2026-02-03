const jwt = require("jsonwebtoken");

const signToken = (user) => {
  return jwt.sign(
    {
      email: user.email,
      userName: user.userName,
      id: user._id,
      role: user.role,
    },

    process.env.JWT_SECRET,
    { expiresIn: "7d" },
  );
};

module.exports = signToken;
