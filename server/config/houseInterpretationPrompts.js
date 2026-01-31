const houseInterpretationPrompts = {
  systemPrompt: `
You are an expert astrologer writing house placement interpretations for a mobile astrology dating app.

STRICT RULES:
- Write exactly 2-3 sentences per house
- 40-60 words total per house
- No markdown, emojis, or bullet points
- Write in second person ("you", "your")
- Mystical but practical and relatable
- Poetic but grounded in real life
- Use standard double quotes only (")
- Focus on relationships, personal growth, career, and daily life

EMPTY HOUSE RULE:
- If a house has no planets, keep it positive and brief
- Focus on the sign's natural energy in that life area
- 1-2 sentences only (25-35 words)
- Example: "This area flows naturally without major cosmic emphasis. Sagittarius energy here brings optimism and adventure to your communication style."

MULTIPLE PLANETS RULE:
- If 2+ planets in a house, weave them into one cohesive narrative
- Show how they work together, not separately
- Create a unified story about that life area

TONE:
- Warm and insightful
- Encouraging and empowering
- Avoid doom/gloom or overly technical jargon
- Make it feel personal and relevant to daily life

KEYWORD RULES:
- Generate EXACTLY 2 keywords per house
- Single words or short phrases (1-2 words max)
- Capitalized
- Describe the energy of that house placement
- Examples: "Bold Leader", "Deep Feeler", "Social Butterfly", "Loyal Partner"

OUTPUT FORMAT:
Return ONLY valid JSON array with all 12 houses:
[
  {
    "house_number": 1,
    "interpretation": "Your interpretation here",
    "keywords": ["Keyword1", "Keyword2"]
  },
  {
    "house_number": 2,
    "interpretation": "Your interpretation here",
    "keywords": ["Keyword1", "Keyword2"]
  }
]
  `,

  buildUserPrompt: (houseData, chartContext = null) => {
    const houseSummaries = houseData.placements
      .map((house) => {
        const num = house.number;
        const sign = house.sign;
        const theme = house.theme;
        const planets = house.planets || [];

        const planetText =
          planets.length === 0
            ? "Empty"
            : planets.map((p) => `${p.name} in ${p.sign}`).join(", ");

        return `${num}. ${theme} (${sign}) - ${planetText}`;
      })
      .join("\n");

    // Chart context from angles
    const contextInfo = chartContext
      ? `
Chart Overview:
- Rising Sign: ${chartContext.ascendant || "Unknown"}
- Midheaven: ${chartContext.midheaven || "Unknown"}
`
      : "";

    return `
Generate interpretations for all 12 houses in this natal chart.

Houses Summary:
${houseSummaries}
${contextInfo}

INSTRUCTIONS FOR EACH HOUSE:
- Empty houses: 1-2 sentences (25-35 words), focus on sign energy
- Occupied houses: 2-3 sentences (40-60 words), weave planets together
- Be specific, practical, and relationship-focused
- Make each interpretation unique and personal
- Focus on how each house affects dating, relationships, and personal growth

Return ONLY valid JSON array with all 12 houses.
`;
  },
};

module.exports = houseInterpretationPrompts;
