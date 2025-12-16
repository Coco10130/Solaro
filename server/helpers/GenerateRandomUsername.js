function generateRandomUsername(prefix = "User", length = 6) {
  const chars =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
  let random = "";

  for (let i = 0; i < length; i++) {
    random += chars.charAt(Math.floor(Math.random() * chars.length));
  }

  return `${prefix}${random}`;
}

module.exports = generateRandomUsername;
