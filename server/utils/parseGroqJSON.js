const HttpError = require("./httpErrorUtil");

function parseGroqJSON(text) {
  if (!text) {
    throw new HttpError("Empty Groq response", 400);
  }

  let cleaned = text
    .replace(/```json/gi, "")
    .replace(/```/g, "")
    .trim();

  if (cleaned === "{}") {
    return {};
  }

  const match = cleaned.match(/^\{[\s\S]*\}$/);

  if (!match) {
    throw new HttpError("No valid JSON object found in Groq output", 400);
  }

  try {
    return JSON.parse(match[0]);
  } catch (err) {
    throw new HttpError("Failed to parse Groq JSON output", 400);
  }
}

module.exports = parseGroqJSON;
