const HttpError = require("./httpErrorUtil");

function parseGroqJSON(text) {
  if (!text) {
    throw new HttpError("Empty Groq response", 400);
  }

  // Remove markdown code blocks
  let cleaned = text
    .replace(/```json\s*/gi, "")
    .replace(/```\s*/g, "")
    .trim();

  // Find JSON start (either { or [)
  const objStart = cleaned.indexOf("{");
  const arrStart = cleaned.indexOf("[");

  // Determine which comes first (or if only one exists)
  let jsonStart = -1;
  if (objStart !== -1 && arrStart !== -1) {
    jsonStart = Math.min(objStart, arrStart);
  } else if (objStart !== -1) {
    jsonStart = objStart;
  } else if (arrStart !== -1) {
    jsonStart = arrStart;
  }

  // Find JSON end (either } or ])
  const objEnd = cleaned.lastIndexOf("}");
  const arrEnd = cleaned.lastIndexOf("]");
  const jsonEnd = Math.max(objEnd, arrEnd);

  if (jsonStart === -1 || jsonEnd === -1) {
    console.error("Could not find JSON in response:", cleaned);
    throw new HttpError("No valid JSON found in Groq output", 400);
  }

  // Extract the JSON portion
  cleaned = cleaned.substring(jsonStart, jsonEnd + 1);

  // Handle empty object/array
  if (cleaned === "{}" || cleaned === "[]") {
    return cleaned === "{}" ? {} : [];
  }

  try {
    const parsed = JSON.parse(cleaned);
    return parsed;
  } catch (err) {
    console.error("Failed to parse JSON:", cleaned);
    console.error("Parse error:", err.message);
    throw new HttpError(
      `Failed to parse Groq JSON output: ${err.message}`,
      400,
    );
  }
}

module.exports = parseGroqJSON;
