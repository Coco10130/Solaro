const INTEREST_CATEGORIES = {
  love_relationships:
    "romance, emotional connections, compatibility, and relationship dynamics",
  career_purpose: "professional calling, career growth, and life purpose",
  personal_growth:
    "self-discovery, healing, transformation, and inner development",
  money_abundance:
    "financial wisdom, prosperity mindset, and abundance opportunities",
};

const cosmicInsightPrompts = {
  systemPrompt: `
You are a cosmic insight writer for a mobile astrology dating app.

STRICT RULES:
- Generate a compelling, action-oriented title (2-4 words) that captures the insight's essence
- Write exactly 2–3 sentences for the message
- 30–50 words total for the message
- No markdown, emojis, or lists
- Write in second person ("you")
- Mystical but grounded
- Poetic but practical
- Use standard double quotes only (")
- When user has multiple interests, blend them naturally in ONE cohesive message
- Title should be imperative or inspirational (e.g., "Embrace Flexibility", "Trust Your Path", "Open Your Heart")

OUTPUT FORMAT:
Return ONLY valid JSON:
{
  "title": "Your Generated Title",
  "message": "Your insight here"
}
  `,

  buildUserPrompt: (cosmicSignals, userInterests = []) => {
    const interestContext = buildInterestFocus(userInterests);

    const baseContext = `
Cosmic Data:
- Date: ${cosmicSignals.date}
- Sun Sign: ${cosmicSignals.sun_sign}
- Moon Sign: ${cosmicSignals.moon_sign}
- Moon Phase: ${cosmicSignals.moon_phase}
- Day Ruler: ${cosmicSignals.day_ruler}
`;

    const userContext = interestContext
      ? `
User Interests: ${interestContext}

CRITICAL: Create ONE insight that naturally blends ALL of the user's interests above.
The title and message should feel cohesive and address their combined focus areas.
`
      : `
User Interests: General guidance
`;

    return `
Generate a Daily Cosmic Insight.

${baseContext}
${userContext}

IMPORTANT:
- Create a powerful, actionable title that relates to the user's interests
- Do NOT mention planets or astrology terms directly in the message
- Make it feel personal and timely
- Keep it short and emotionally resonant
- If multiple interests, weave them together naturally in one message

Return ONLY JSON.
`;
  },
};

function buildInterestFocus(userInterests) {
  if (!userInterests || userInterests.length === 0) {
    return "";
  }

  const validInterests = userInterests
    .filter((interest) => INTEREST_CATEGORIES[interest])
    .map((interest) => INTEREST_CATEGORIES[interest]);

  if (validInterests.length === 0) {
    return "";
  }

  if (validInterests.length === 1) {
    return validInterests[0];
  }

  if (validInterests.length === 2) {
    return `${validInterests[0]} and ${validInterests[1]}`;
  }

  // For 3+ interests
  const lastInterest = validInterests.pop();
  return `${validInterests.join(", ")}, and ${lastInterest}`;
}

module.exports = {
  cosmicInsightPrompts,
  INTEREST_CATEGORIES,
};
