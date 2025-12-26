module.exports = function parseGroqJSON(text) {
  if (!text) {
    throw new Error("Empty Groq response");
  }

  // Remove markdown fences
  let cleaned = text
    .replace(/```json/gi, "")
    .replace(/```/g, "")
    .trim();

  const match = cleaned.match(/\{[\s\S]*\}/);

  if (!match) {
    console.error("No JSON object found:", cleaned);
    throw new Error("No JSON object found in Groq output");
  }

  try {
    return JSON.parse(match[0]);
  } catch (err) {
    console.error("Groq JSON parse failed:", match[0]);
    throw new Error("Failed to parse Groq JSON output");
  }
};
