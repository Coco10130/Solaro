const Groq = require("groq-sdk");

class GroqService {
  constructor() {
    this.client = new Groq({
      apiKey: process.env.GROQ_API_KEY,
    });

    this.model = process.env.GROQ_MODEL || "llama-3.3-70b-versatile";

    // Tag mapping based on cosmic influences
    this.tagMapping = {
      Mercury: ["Communication", "Clarity"],
      Venus: ["Love", "Harmony", "Connection"],
      Mars: ["Passion", "Growth"],
      Moon: ["Intuition", "Reflection"],
      Sun: ["Creativity", "Growth"],
      Jupiter: ["Growth", "Connection"],
      Saturn: ["Reflection", "Clarity"],
    };
  }

  async generateDailyCosmicInsight(cosmicSignals, userProfile = null) {
    // Get contextual tag suggestions based on day ruler
    const suggestedTags = this._getSuggestedTags(cosmicSignals);

    const systemPrompt = `
You are a cosmic insight writer for a mobile astrology dating app.
Your task is to generate ONE daily cosmic insight that feels mystical yet grounded.

STRICT RULES:
- Write exactly 2-3 sentences for the message
- Total message length: 30-50 words
- No markdown, no emojis
- Write in second person ("you")
- Sound mystical but practical, poetic but not vague
- Focus on themes relevant to dating, relationships, and personal growth

TAG RULES:
- Generate exactly 2 tags that match your message theme
- Tags should be single words, capitalized (e.g., "Love", "Adventure", "Mystery")
- Be creative - choose tags that truly reflect the cosmic energy of the day
- Tags should feel relevant to dating, relationships, or personal growth

YOU MUST RETURN THIS EXACT JSON STRUCTURE AND NOTHING ELSE:
{"title": "Daily Cosmic Insight", "message": "Your 2-3 sentence insight here...", "tags": ["Tag1", "Tag2"]}
`;

    const userPrompt = this._buildUserPrompt(cosmicSignals, userProfile);

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.8, // Slightly higher for more variety
        max_tokens: 300,
      });

      const rawText = response.choices[0]?.message?.content?.trim() || "";

      console.log("=== GROQ RAW RESPONSE ===");
      console.log(rawText);

      const parsed = this._parseJSON(rawText);

      console.log("=== PARSED JSON ===");
      console.log(parsed);

      const message =
        parsed.message ||
        parsed.daily_cosmic_insight ||
        parsed.insight ||
        parsed.content ||
        "";

      // Validate and fallback tags based on cosmic data, not hardcoded
      const tags = this._validateTags(parsed.tags, suggestedTags);

      return {
        title: parsed.title || "Daily Cosmic Insight",
        message: message,
        tags:
          Array.isArray(parsed.tags) && parsed.tags.length > 0
            ? parsed.tags
            : ["Cosmic", "Energy"], // minimal fallback only if parsing fails
        date: cosmicSignals.date,
        moon_phase: cosmicSignals.moon_phase,
      };
    } catch (error) {
      console.error("Groq API Error:", error);
      throw error;
    }
  }

  /**
   * Get suggested tags based on cosmic signals
   */
  _getSuggestedTags(cosmicSignals) {
    const dayRuler = cosmicSignals.day_ruler;
    const baseTags = this.tagMapping[dayRuler] || ["Intuition", "Connection"];

    // Add moon phase influence
    const moonPhase = cosmicSignals.moon_phase?.toLowerCase() || "";

    if (moonPhase.includes("new")) {
      baseTags.push("Growth", "Creativity");
    } else if (moonPhase.includes("full")) {
      baseTags.push("Clarity", "Passion");
    } else if (moonPhase.includes("waning")) {
      baseTags.push("Reflection", "Harmony");
    } else if (moonPhase.includes("waxing")) {
      baseTags.push("Growth", "Connection");
    }

    // Return unique tags
    return [...new Set(baseTags)];
  }

  /**
   * Validate tags array, fallback to cosmic-based suggestions
   */
  _validateTags(tags, suggestedTags) {
    const validTags = [
      "Communication",
      "Intuition",
      "Love",
      "Creativity",
      "Growth",
      "Connection",
      "Clarity",
      "Passion",
      "Harmony",
      "Reflection",
    ];

    if (Array.isArray(tags) && tags.length >= 2) {
      // Filter to only valid tags
      const filtered = tags.filter((tag) => validTags.includes(tag));
      if (filtered.length >= 2) {
        return filtered.slice(0, 2);
      }
    }

    // Fallback: use suggested tags based on cosmic data
    return suggestedTags.slice(0, 2);
  }

  _buildUserPrompt(cosmicSignals, userProfile = null) {
    const baseContext = `
Current Cosmic Data:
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
Generate a Daily Cosmic Insight based on the following:

${baseContext}
${userContext}

IMPORTANT:
- Weave the cosmic data naturally into the message
- Do NOT explicitly mention planet names or technical terms
- Focus on themes relevant to dating, relationships, and personal growth
- Make it feel personal and timely
- Keep the message SHORT: 2-3 sentences, 30-50 words max

Return ONLY valid JSON.
`;
  }

  _parseJSON(text) {
    try {
      let cleaned = text
        .replace(/```json\s*/gi, "")
        .replace(/```\s*/g, "")
        .trim();

      return JSON.parse(cleaned);
    } catch (error) {
      console.error("JSON Parse Error:", error);
      console.error("Raw text:", text);
      return {};
    }
  }
}

module.exports = new GroqService();
