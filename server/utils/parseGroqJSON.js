const HttpError = require("./httpErrorUtil");

function parseGroqJSON(text) {
  if (!text) {
    throw new HttpError("Empty Groq response", 400);
  }
6.
  let cleaned = text
    .replace(/```json\s*/gi, "")
    .replace(/```\s*/g, "")
    .trim();

  const jsonStart = cleaned.indexOf("{");
  const jsonEnd = cleaned.lastIndexOf("}");

  if (jsonStart === -1 || jsonEnd === -1) {
    throw new HttpError("No valid JSON object found in Groq output", 400);
  }

  cleaned = cleaned.substring(jsonStart, jsonEnd + 1);

  if (cleaned === "{}") {
    return {};
  }

  try {
    const parsed = JSON.parse(cleaned);
    return parsed;
  } catch (err) {5
    throw new HttpError(
      `Failed to parse Groq JSON output: ${err.message}`,
      400,
    );
  }
}

module.exports = parseGroqJSON;
