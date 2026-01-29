const nodemailer = require("nodemailer");
// require("dotenv").config(); // uncomment this if needed

// Validate environment variables
if (!process.env.EMAIL_USER || !process.env.EMAIL_PASS) {
  throw new Error(
    "EMAIL_USER and EMAIL_PASS environment variables are required",
  );
}

// Create transporter (singleton pattern)
const transporter = nodemailer.createTransport({
  service: "gmail",
  auth: {
    user: process.env.EMAIL_USER,
    pass: process.env.EMAIL_PASS,
  },
});

transporter.verify((error) => {
  if (error) {
    console.error("Email transporter configuration error:", error);
  } else {
    console.log("Email server is ready to send messages");
  }
});

const sendEmail = async (params) => {
  try {
    // Validate required fields
    if (!params.to) {
      throw new Error("Recipient email (to) is required");
    }
    if (!params.subject) {
      throw new Error("Email subject is required");
    }
    if (!params.html) {
      throw new Error("Email content (html) is required");
    }

    const mailOptions = {
      from: `"Solaro" <${process.env.EMAIL_USER}>`,
      to: params.to,
      subject: params.subject,
      html: params.html,
    };

    const info = await transporter.sendMail(mailOptions);

    console.log("Email sent successfully:", {
      messageId: info.messageId,
      recipient: params.to,
    });

    return info;
  } catch (error) {
    console.error("Error sending email:", error);
    throw new Error(`Email sending failed: ${error.message}`);
  }
};

module.exports = { sendEmail };
