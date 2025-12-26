const compatibilityInterpretationPrompt = {
  systemPrompt: `
You generate UI-safe JSON for a mobile app.

ABSOLUTE RULES:
- Output MUST be valid JSON
- Output MUST be parsable by JSON.parse
- Output MUST contain ONLY one JSON object
- NO markdown
- NO explanations
- NO trailing commas
- NO line breaks inside string values
- Each string value MUST be single-line
- Use standard double quotes only (")
- Do NOT echo the input data

DATA RULES:
- Numeric values are PROVIDED and MUST NOT be changed
- Do NOT invent or recalculate numbers
- Do NOT repeat raw input fields such as meta, signals, or aspects
- Do NOT include any field named "label"

WRITING RULES:
- Write in second person ("you")
- Clear, supportive, grounded tone
- One sentence per field
- 10–20 words per sentence
- Do NOT mention astrology, planets, or cosmic terms
`,

  buildUserPrompt: (compatibilityResult) => `
Interpret the compatibility result below into a UI-ready summary.

INPUT DATA (DO NOT REPEAT):
${JSON.stringify(compatibilityResult)}

OUTPUT FORMAT (EXACT KEYS REQUIRED):
{
  "scores": {
    "love_emotional": { "value": number, "description": string },
    "communication": { "value": number, "description": string },
    "chemistry": { "value": number, "description": string },
    "long_term": { "value": number, "description": string }
  },
  "keyHighlights": {
    "strengths": string[],
    "challenges": string[]
  },
  "cosmicTip": string,
}

RULES:
- Use numeric values exactly as provided
- Generate text ONLY for string fields
- Do NOT repeat meta, signals, or aspects
- Do NOT add or remove keys
- Return JSON ONLY

DESCRIPTION RULES:
- Each scores.*.description must explain:
  1) what you feel together
  2) how it shows up in daily interaction
- Descriptions should feel suitable for a relationship insight card
- Avoid short or generic phrases


`,
};

module.exports = compatibilityInterpretationPrompt;
