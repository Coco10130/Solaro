module.exports = function parseGroqJSON(text) {
  if (!text) {
    throw new Error("Empty Groq response");
  }

  const cleaned = text
    .replace(/```json/gi, "")
    .replace(/```/g, "")
    .trim();

  try {
    return JSON.parse(cleaned);
  } catch (err) {
    console.error("Groq JSON parse failed:", cleaned);
    throw new Error("Failed to parse Groq JSON output");
  }
};
