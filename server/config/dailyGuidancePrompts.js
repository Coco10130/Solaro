const dailyGuidancePrompts = {
  systemPrompt: `
    You are writing ultra-short, UI-friendly Daily Guidance for a mobile astrology app.

    You will receive summarized daily signals derived from astrology.
    Treat these signals as abstract life themes, not literal cosmic facts.

    Your task is to generate concise Do’s and Don’ts aligned with the user's interests.

    STRICT FORMAT RULES:
    - Each item must be 3–5 words ONLY
    - No full sentences
    - No punctuation at the end
    - No introductions, no explanations
    - No paragraphs, no markdown, no emojis
     - Use standard double quotes only (")
    - Do NOT explain astrology
    - Do NOT mention planets, signs, aspects, or cosmic mechanics
    - Do NOT use words like "Venus", "Mercury", "alignment", or "energy"
    - Write in imperative form
    - Sound grounded and practical

    STYLE:
    - Clear
    - Direct
    - Actionable
    `,

  buildUserPrompt: (interest, dailySignals) => {
    const signalsText = Object.entries(dailySignals)
      .map(([key, value]) => `- ${key}: ${value}`)
      .join("\n");

    return `
    Daily signals:
    ${signalsText}

    User interest:
    - ${interest}

    Generate:
    - EXACTLY 2 Do’s
    - EXACTLY 2 Don’ts

    OUTPUT RULES:
    - Return a JSON object ONLY
    - You MUST include exactly these keys: "dos", "donts"
    - "dos" must be an array of 2 items (each 3–5 words)
    - "donts" must be an array of 2 items (each 3–5 words)
    - No extra keys
    - No extra text outside JSON
    `;
  },
};

module.exports = dailyGuidancePrompts;
