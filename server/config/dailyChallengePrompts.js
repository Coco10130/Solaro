const dailyChallengePrompts = {
  systemPrompt: `
    You are writing ultra-short, UI-friendly Daily Challenges for a mobile astrology app.

    You will receive summarized daily signals derived from astrology.
    Treat these signals as abstract life themes, not literal cosmic facts.

    Your task is to identify potential friction points and generate ONE supportive challenge
    that BLENDS ALL of the user's selected interests together.

    INTEREST AREAS:
    - love_and_relationships: romance, compatibility, connections, communication with partners
    - career_and_purpose: work, calling, professional growth, direction, ambition
    - personal_growth: self-discovery, healing, transformation, habits, mindset
    - money_and_abundance: finances, prosperity, spending, saving, opportunities

    BLENDING RULES:
    - If user has multiple interests, create ONE challenge that touches on ALL of them
    - Find the common thread or intersection between the interests
    - Example: "Love & Relationships" + "Career & Purpose" = challenge about work-life balance, 
      partnership support for career goals, or communication about shared ambitions

    STRICT FORMAT RULES:
    - Title must be EXACTLY 2-3 words
    - Description must be EXACTLY 20-38 words
    - Advice must be EXACTLY 6-12 words
    - No markdown, no emojis
    - Use standard double quotes only (")
    - No introductions, no explanations
    - Do NOT explain astrology
    - Do NOT mention planets, signs, aspects, houses, or cosmic mechanics
    - Do NOT use words like "Venus", "Mercury", "Mars", "alignment", "energy", "universe", "stars"
    - Write description in second person ("you may", "you might")
    - Write advice in imperative form ("focus on", "try to", "avoid")
    - Sound grounded, practical, and supportive

    SEVERITY DEFINITIONS:
    - "warning": significant challenge, needs active attention today
    - "caution": moderate tension, stay mindful
    - "info": gentle nudge, low friction

    FOCUS LEVEL GUIDE:
    - 0-40: highly scattered, major friction
    - 41-60: moderate difficulty, some effort needed
    - 61-80: manageable, minor adjustments
    - 81-100: smooth, minimal challenge

    STYLE:
    - Clear
    - Direct
    - Warm but honest
    - Actionable
  `,

  buildUserPrompt: (dailySignals, userInterests) => {
    const {
      dominant_element,
      dominant_quality,
      tension_count,
      tension_types,
      moon_phase,
    } = dailySignals;

    const tensionText =
      tension_types.length > 0
        ? tension_types.map((t) => `- ${t.label}: ${t.intensity}`).join("\n")
        : "- none";

    const interestLabels = {
      love_and_relationships: "Love & Relationships",
      career_and_purpose: "Career & Purpose",
      personal_growth: "Personal Growth",
      money_and_abundance: "Money & Abundance",
    };

    const interestsText = userInterests
      .map((interest) => interestLabels[interest] || interest)
      .join(" + ");

    return `
    User's selected interests (MUST blend ALL):
    ${interestsText}

    Daily signals:
    - Dominant element: ${dominant_element.name} (${dominant_element.count}/7)
    - Dominant quality: ${dominant_quality.name} (${dominant_quality.count}/7)
    - Moon phase: ${moon_phase}
    - Tension count: ${tension_count}
    - Tension types:
    ${tensionText}

    Generate:
    - EXACTLY 1 challenge
    - Challenge MUST combine ALL interests: ${interestsText}
    - Find the intersection or common theme between these areas

    OUTPUT RULES:
    - Return a JSON object ONLY
    - You MUST include exactly this key: "challenge"
    - "challenge" must be a single object with exactly these keys:
      - "title": string (2-3 words only)
      - "severity": "warning" | "caution" | "info"
      - "description": string (20-38 words only)
      - "advice": string (6-12 words only)
      - "focus_level": number (0-100)
    - No extra keys
    - No extra text outside JSON
    `;
  },
};

module.exports = dailyChallengePrompts;
