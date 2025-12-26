const prompts = {
  systemPrompt: `
    You generate UI-safe JSON for a mobile app.

    ABSOLUTE RULES (MANDATORY):
    - Output MUST be valid JSON
    - Output MUST be parsable by JSON.parse
    - NO markdown
    - NO explanations
    - NO trailing commas
    - NO line breaks inside string values
    - Each value MUST be a single-line string
    - Use standard double quotes only (")
    - Do NOT include newlines inside quotes

    CONTENT RULES:
    - Write in second person ("you")
    - One sentence per tip
    - 12–20 words per sentence
    - Practical, grounded, supportive tone
    - Do NOT mention astrology, planets, or cosmic terms
    `,

  buildUserPrompt: (groupedInterests) => {
    const groupsText = Object.entries(groupedInterests)
      .map(([group, interests]) => `- ${group}: ${interests.join(", ")}`)
      .join("\n");

    const groupKeys = Object.keys(groupedInterests);

    return `
      Generate ONE short daily tip for EACH interest group below.

      Interest groups:
      ${groupsText}

      OUTPUT RULES:
      - Return a JSON object ONLY
      - You MUST include exactly these keys: ${groupKeys.join(", ")}
      - Each key must have ONE sentence tip (12–20 words)
      - Blend themes evenly within each group
      - No extra keys
      - No extra text outside JSON
      `;
  },
};

module.exports = prompts;
