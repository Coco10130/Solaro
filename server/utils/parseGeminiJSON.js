function parseGeminiJSON(text) {
  if (!text) {
    throw new Error("Empty Gemini response");
  }

  const cleaned = text
    .replace(/```json/g, "")
    .replace(/```/g, "")
    .trim();

  try {
    return JSON.parse(cleaned);
  } catch (err) {
    throw new Error("Failed to parse Gemini JSON output");
  }
}

module.exports = parseGeminiJSON;
