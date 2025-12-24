require("dotenv").config();

const config = {
  server: {
    port: process.env.PORT || 8080,
    nodeEnv: process.env.NODE_ENV || "development",
  },

  gemini: {
    apiKey: process.env.GEMINI_API_KEY,
    model: process.env.GEMINI_MODEL || "gemini-2.5-flash",
    generationConfig: {
      temperature: 0.7,
      maxOutputTokens: 300,
      topP: 0.9,
      topK: 40,
    },
  },

  groq: {
    apiKey: process.env.GROQ_API_KEY,
    model: process.env.GROQ_MODEL || "llama-3.3-70b-versatile",
    generationConfig: {
      temperature: 0.8,
      maxTokens: 300,
    },
  },
};

/**
 * Validate required environment variables
 */
const requiredEnvVars = ["GEMINI_API_KEY", "GROQ_API_KEY"];

for (const envVar of requiredEnvVars) {
  if (!process.env[envVar]) {
    throw new Error(`Missing required environment variable: ${envVar}`);
  }
}

module.exports = config;
