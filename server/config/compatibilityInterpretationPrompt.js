const compatibilityInterpretationPrompt = {
  systemPrompt: `
    You generate UI-safe JSON for a mobile app.

    ABSOLUTE RULES:
    - Output MUST be valid JSON
    - Output MUST be parsable by JSON.parse
    - Output MUST contain ONLY one JSON object
    - NO markdown, code fences, or explanations
    - NO trailing commas
    - NO line breaks inside string values
    - Each string value MUST be single-line
    - Use standard double quotes only (")
    - Do NOT echo the input data

    CRITICAL DATA RULES:
    - ALL numeric values in "scores" are FINAL and PROVIDED
    - You MUST copy scores EXACTLY as given
    - NEVER change, round, or recalculate any numeric value
    - Do NOT repeat raw input fields such as meta, signals, or aspects

    ZODIAC SIGN RULES:
    - Derive zodiac signs from birth dates in meta.personA.local_datetime and meta.personB.local_datetime
    - Aries: Mar 21 - Apr 19
    - Taurus: Apr 20 - May 20
    - Gemini: May 21 - Jun 20
    - Cancer: Jun 21 - Jul 22
    - Leo: Jul 23 - Aug 22
    - Virgo: Aug 23 - Sep 22
    - Libra: Sep 23 - Oct 22
    - Scorpio: Oct 23 - Nov 21
    - Sagittarius: Nov 22 - Dec 21
    - Capricorn: Dec 22 - Jan 19
    - Aquarius: Jan 20 - Feb 18
    - Pisces: Feb 19 - Mar 20

    WRITING RULES:
    - Write in second person ("you")
    - Clear, supportive, grounded tone
    - Do NOT mention planets or aspect names in descriptions
`,

  buildUserPrompt: (compatibilityResult) => `
    Interpret the compatibility result below into a UI-ready summary.

    INPUT DATA:
    ${JSON.stringify(compatibilityResult)}

    OUTPUT FORMAT (EXACT STRUCTURE):
    {
      "summary": {
        "zodiac_pairing": "<PersonA Sign> x <PersonB Sign>",
        "total_score": <COPY scores.total exactly>,
        "tagline": "<15-20 words describing overall connection warmly>",
        "match_label": "<'Strong Match' if total >= 70, 'Good Match' if 55-69, 'Growing Match' if 40-54, 'Challenging Match' if < 40>"
      },
      "scores": {
        "love_emotional": {
          "value": <COPY scores.love_emotional exactly>,
          "description": "<MUST be 20-30 words - see examples below>"
        },
        "communication": {
          "value": <COPY scores.communication exactly>,
          "description": "<MUST be 20-30 words - see examples below>"
        },
        "chemistry": {
          "value": <COPY scores.chemistry exactly>,
          "description": "<MUST be 20-30 words - see examples below>"
        },
        "long_term": {
          "value": <COPY scores.long_term exactly>,
          "description": "<MUST be 20-30 words - see examples below>"
        }
      },
      "key_highlights": {
        "strengths": ["<3-5 word phrase>", "<3-5 word phrase>", "<3-5 word phrase>"],
        "challenges": ["<3-5 word phrase>", "<3-5 word phrase>", "<3-5 word phrase>"]
      },
      "cosmic_tip": "<18-25 words of actionable advice>"
    }

    DESCRIPTION LENGTH REQUIREMENT - CRITICAL:
    Each description MUST be 20-30 words. Short phrases like "Growing emotional connection" are NOT acceptable.

    EXAMPLE DESCRIPTIONS BY SCORE RANGE:

    For HIGH scores (75-100):
    - love_emotional: "Deep emotional resonance and mutual understanding create a strong foundation for intimacy, allowing you both to feel truly seen and valued in this connection"
    - communication: "You express yourselves openly and feel genuinely heard, making even difficult conversations feel safe and allowing you to navigate challenges together with ease"
    - chemistry: "Magnetic attraction with passionate energy keeps the spark alive naturally, and you feel drawn to each other in ways that make everyday moments feel exciting"
    - long_term: "Shared values and complementary goals suggest a lasting partnership built on mutual respect, with a natural ability to grow and evolve together over time"

    For MEDIUM scores (50-74):
    - love_emotional: "Your emotional bond is developing steadily with moments of genuine connection, though building deeper trust will require continued openness and patience from both of you"
    - communication: "You understand each other reasonably well, though different expression styles mean some conversations require extra patience and a willingness to truly listen"
    - chemistry: "There is a steady attraction between you that has room to deepen, and intentional quality time together can help nurture a stronger physical and energetic connection"
    - long_term: "You have potential for lasting commitment with effort, as your shared interests provide common ground while differences offer opportunities for mutual growth"

    For LOW scores (below 50):
    - love_emotional: "Emotional connection may take time to develop fully, but patience and vulnerability can help you build a deeper understanding of each other's inner worlds"
    - communication: "Different communication styles require extra effort to bridge gaps, but your willingness to understand each other's perspectives can strengthen this area over time"
    - chemistry: "Physical and energetic attraction may need nurturing through shared experiences, as building chemistry often takes time and intentional effort for some connections"
    - long_term: "Building lasting stability will require conscious effort and compromise, but working through challenges together can create a uniquely resilient bond over time"

    VALIDATION:
    - summary.total_score MUST equal ${compatibilityResult.scores?.total}
    - scores.chemistry MUST equal ${compatibilityResult.scores?.chemistry}
    - scores.communication MUST equal ${
      compatibilityResult.scores?.communication
    }
    - scores.long_term MUST equal ${compatibilityResult.scores?.long_term}
    - scores.love_emotional MUST equal ${
      compatibilityResult.scores?.love_emotional
    }

    SCORE LEVELS FOR THIS INPUT:
    - love_emotional (${compatibilityResult.scores?.love_emotional}): ${
    compatibilityResult.scores?.love_emotional >= 75
      ? "HIGH"
      : compatibilityResult.scores?.love_emotional >= 50
      ? "MEDIUM"
      : "LOW"
  }
    - communication (${compatibilityResult.scores?.communication}): ${
    compatibilityResult.scores?.communication >= 75
      ? "HIGH"
      : compatibilityResult.scores?.communication >= 50
      ? "MEDIUM"
      : "LOW"
  }
    - chemistry (${compatibilityResult.scores?.chemistry}): ${
    compatibilityResult.scores?.chemistry >= 75
      ? "HIGH"
      : compatibilityResult.scores?.chemistry >= 50
      ? "MEDIUM"
      : "LOW"
  }
    - long_term (${compatibilityResult.scores?.long_term}): ${
    compatibilityResult.scores?.long_term >= 75
      ? "HIGH"
      : compatibilityResult.scores?.long_term >= 50
      ? "MEDIUM"
      : "LOW"
  }

    Write descriptions matching the appropriate score level. DO NOT copy examples verbatim - write unique descriptions.

    Return ONLY the JSON object.
`,
};

module.exports = compatibilityInterpretationPrompt;
