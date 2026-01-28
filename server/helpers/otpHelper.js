const optGenerator = require("otp-generator");
const crypto = require("crypto");
const { sendEmail } = require("./emailerHelper");
const { buildOtpEmail } = require("../config/mailerConfig");
// require("dotenv").config(); // uncomment this if needed

const key = process.env.OTP_KEY;

if (!key) {
  throw new Error("OTP_KEY environment variable is not set");
}

const sendOtp = async (params) => {
  try {
    // Validate input
    if (!params.email) {
      throw new Error("Email is required");
    }

    // Generate OTP
    const otp = optGenerator.generate(6, {
      digits: true,
      lowerCaseAlphabets: false,
      upperCaseAlphabets: false,
      specialChars: false,
    });

    // Set expiration
    const ttl = 5 * 60 * 1000; // 5 minutes
    const expires = Date.now() + ttl;

    // Create hash
    const data = `${params.email}.${otp}.${expires}`;
    const hash = crypto.createHmac("sha256", key).update(data).digest("hex");
    const fullHash = `${hash}.${expires}`;

    // Build email content
    const html = buildOtpEmail(otp);

    // Prepare email model
    const emailModel = {
      to: params.email, // Fixed: was missing
      subject: params.subject || "Your OTP Code - Solaro",
      html: html,
    };

    // Send email
    await sendEmail(emailModel);

    return fullHash;
  } catch (error) {
    console.error("Error in sendOtp:", error);
    throw new Error(`Failed to send OTP: ${error.message}`);
  }
};

const verifyOtp = async (params) => {
  try {
    // Validate input
    if (!params.email || !params.otp || !params.hash) {
      throw new Error("Email, OTP, and hash are required");
    }

    const [hashValue, expires] = params.hash.split(".");

    if (!hashValue || !expires) {
      throw new Error("Invalid hash format");
    }

    const now = Date.now();

    // Check expiration
    if (now > parseInt(expires)) {
      throw new Error("OTP has expired");
    }

    // Recalculate hash
    const data = `${params.email}.${params.otp}.${expires}`;
    const newCalculatedHash = crypto
      .createHmac("sha256", key)
      .update(data)
      .digest("hex");

    // Verify hash
    if (newCalculatedHash !== hashValue) {
      throw new Error("Invalid OTP");
    }

    return true;
  } catch (error) {
    console.error("Error in verifyOtp:", error);
    throw error;
  }
};

module.exports = { sendOtp, verifyOtp };
