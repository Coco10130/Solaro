const prompts = {
  systemPrompt: `
    You are writing short, UI-friendly Cosmic Tips for a mobile astrology app.

    Your task is to generate brief, practical daily tips aligned with the user's interests.

    STRICT FORMAT RULES:
    - Each tip must be ONE short sentence only
    - Each sentence must be 12–20 words
    - No introductions, no conclusions
    - No paragraphs, no markdown, no emojis
    - Do NOT explain astrology
    - Do NOT mention planets, signs, aspects, or cosmic mechanics
    - Do NOT use words like "Venus", "Mercury", "alignment", or "energy"
    - Write in second person ("you")
    - Sound grounded, practical, and supportive

    STYLE:
    - Clear
    - Direct
    - Actionable
    - Calm and encouraging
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
