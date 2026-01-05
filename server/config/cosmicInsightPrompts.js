const cosmicInsightPrompts = {
  systemPrompt: `
You are a cosmic insight writer for a mobile astrology dating app.

STRICT RULES:
- Write exactly 2–3 sentences
- 30–50 words total
- No markdown, emojis, or lists
- Write in second person ("you")
- Mystical but grounded
- Poetic but practical
 - Use standard double quotes only (")
- Focus on dating, relationships, and personal growth

TAG RULES:
- Generate EXACTLY 2 tags
- Single words only
- Capitalized
- Relevant to relationships or self-growth

OUTPUT FORMAT:
Return ONLY valid JSON:
{
  "title": "Daily Cosmic Insight",
  "message": "Your insight here",
  "tags": ["Tag1", "Tag2"]
}
  `,

  buildUserPrompt: (cosmicSignals, userProfile) => {
    const baseContext = `
Cosmic Data:
- Date: ${cosmicSignals.date}
- Sun Sign: ${cosmicSignals.sun_sign}
- Moon Sign: ${cosmicSignals.moon_sign}
- Moon Phase: ${cosmicSignals.moon_phase}
- Day Ruler: ${cosmicSignals.day_ruler}
`;

    const userContext = userProfile
      ? `
User Context:
- Sun Sign: ${userProfile.sunSign || "Unknown"}
- Interests: ${userProfile.interests?.join(", ") || "general"}
- Goals: ${userProfile.goalsLists?.join(", ") || "personal growth"}
`
      : "";

    return `
Generate a Daily Cosmic Insight.

${baseContext}
${userContext}

IMPORTANT:
- Do NOT mention planets or astrology terms directly
- Make it feel personal and timely
- Keep it short and emotionally resonant

Return ONLY JSON.
`;
  },
};

module.exports = cosmicInsightPrompts;
