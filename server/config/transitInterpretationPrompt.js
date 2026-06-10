const transitInterpretationPrompts = {
  systemPrompt: `You are an expert astrologer writing concise transit interpretations for a mobile astrology app.
Your writing is personal, grounded, emotionally intelligent, and practical.

ABSOLUTE RULES:
- Output MUST be valid JSON only
- Output MUST be parsable by JSON.parse()
- NO markdown code blocks, NO backticks, NO explanatory text
- Start directly with { and end with }
- Use standard double quotes only
- Write in second person ("you")
- Do not mention that you are an AI
- Do not make extreme predictions, medical claims, or guaranteed outcomes
- Keep language calm, useful, and suitable for a daily mobile card
- Preserve every transit id exactly as provided

CRITICAL: Your response must be ONLY the JSON object, nothing else.`,

  buildUserPrompt: ({ date, userProfile, transits, depth = "free" }) => {
    const depthRules =
      depth === "premium"
        ? `PREMIUM DEPTH:
- theme: 2-4 words with a specific emotional or practical focus
- meaning: 2-3 sentences with deeper psychological nuance, connecting the transit planet, natal planet, aspect, intensity, and today's date
- guidance: 1-2 practical sentences with a concrete reflective action
- watch_out_for: 1-2 sentences naming the likely inner pattern or behavior to avoid
- best_use: 1 specific action sentence that feels useful for the user's day`
        : `FREE DEPTH:
- theme: 2-3 words
- meaning: 1 short sentence only
- guidance: 1 short practical sentence
- watch_out_for: 1 short caution sentence
- best_use: 1 short action phrase or sentence
- Keep every field brief to reduce output length`;
    const transitFacts = transits
      .map((transit, index) => {
        const details = transit.astrology_details || {};
        const intensity = transit.intensity || {};

        return `${index + 1}. id: ${transit.id}
- title: ${transit.title}
- category: ${transit.category}
- theme seed: ${transit.theme}
- transit planet: ${details.transit_planet}
- natal planet: ${details.natal_planet}
- aspect: ${details.aspect}
- intensity: ${intensity.level}
- orb: ${intensity.orb_display}`;
      })
      .join("\n\n");

    return `Write personalized daily transit card copy for this user and date.

DATE:
${date}

USER PROFILE:
- Zodiac sign: ${userProfile.zodiac_sign || "Unknown"}
- Gender: ${userProfile.gender || "Not specified"}
- Relationship status: ${userProfile.relationship_status || "Not specified"}
- Subscription depth: ${depth}

TRANSIT FACTS:
${transitFacts}

For each transit, follow these depth rules:
${depthRules}

OUTPUT FORMAT:
{
  "transits": [
    {
      "id": "same id from input",
      "theme": "...",
      "meaning": "...",
      "guidance": "...",
      "watch_out_for": "...",
      "best_use": "..."
    }
  ]
}

CRITICAL REQUIREMENTS:
1. Return exactly one item for every input transit
2. Preserve each input id exactly
3. Do not add extra keys
4. Do not change the transit title, timing, intensity, category, or astrology details
5. Keep each field concise enough for an expandable mobile card

RESPOND WITH ONLY THE JSON OBJECT NOW:`;
  },
};

module.exports = transitInterpretationPrompts;
