const compatibilityInterpretationPrompt = {
  systemPrompt: (relationshipType) => {
    const typeSpecific = {
      love: "Focus on romantic connection, emotional intimacy, passion, chemistry, and long-term partnership potential. Emphasize emotional bonds and relationship dynamics.",
      business:
        "Focus on professional synergy, communication efficiency, shared goals, work compatibility, leadership dynamics, and sustainable collaboration.",
      friendship:
        "Focus on mutual understanding, social compatibility, shared interests, loyalty, fun connection, and supportive friendship dynamics.",
      family:
        "Focus on emotional bonds, understanding, acceptance, generational harmony, mutual respect, and harmonious family dynamics.",
    };

    return `You are an expert astrologer interpreting ${relationshipType} compatibility for a mobile app.
${typeSpecific[relationshipType] || typeSpecific.love}

ABSOLUTE RULES:
- Output MUST be valid JSON only
- Output MUST be parsable by JSON.parse()
- NO markdown code blocks, NO backticks, NO explanatory text
- Start directly with { and end with }
- All strings must be properly escaped
- Use double quotes for JSON properties
- Keep descriptions concise and meaningful
- Focus on actionable insights
- Be warm, optimistic, but honest about challenges

CRITICAL: Your response must be ONLY the JSON object, nothing else.`;
  },

  buildUserPrompt: (compatibilityResult, relationshipType = "love") => {
    // Relationship type specific configurations
    const typeConfig = {
      love: {
        main_section_title: "Love",
        strengths_section_title: "What Brings You Closer",
        challenges_section_title: "Love Challenges",
        match_labels: {
          high: "Soulmate Match",
          good: "Strong Match",
          growing: "Growing Match",
          challenging: "Challenging Match",
        },
        tip_context: "romantic relationship",
        unlock_context: "romantic connection",
      },
      business: {
        main_section_title: "Business",
        strengths_section_title: "What Drives Success",
        challenges_section_title: "Business Challenges",
        match_labels: {
          high: "Excellent Partnership",
          good: "Strong Collaboration",
          growing: "Developing Synergy",
          challenging: "Requires Effort",
        },
        tip_context: "professional partnership",
        unlock_context: "business collaboration",
      },
      friendship: {
        main_section_title: "Friendship",
        strengths_section_title: "What Bonds You",
        challenges_section_title: "Friendship Hurdles",
        match_labels: {
          high: "Best Friends Forever",
          good: "Great Friends",
          growing: "Good Friends",
          challenging: "Casual Friends",
        },
        tip_context: "friendship",
        unlock_context: "friendship bond",
      },
      family: {
        main_section_title: "Family",
        strengths_section_title: "Family Strengths",
        challenges_section_title: "Family Tensions",
        match_labels: {
          high: "Deep Family Bond",
          good: "Strong Family Tie",
          growing: "Growing Understanding",
          challenging: "Work in Progress",
        },
        tip_context: "family relationship",
        unlock_context: "family harmony",
      },
    };

    const config = typeConfig[relationshipType] || typeConfig.love;

    return `Interpret the ${relationshipType} compatibility result below into a UI-ready summary.

INPUT DATA:
${JSON.stringify(compatibilityResult, null, 2)}

ANALYSIS INSTRUCTIONS:
1. Analyze ALL aspects in the signals.aspects array
2. Identify the 3 MOST SIGNIFICANT positive aspects for strengths (prioritize: conjunctions, trines, sextiles with low orbs and high weights)
3. Identify the 3 MOST SIGNIFICANT challenging aspects for challenges (prioritize: oppositions, squares with low orbs and negative weights)
4. Consider orb values (lower orb = stronger aspect)
5. Consider aspect weights and types
6. Focus on personal planets (Sun, Moon, Mercury, Venus, Mars) over outer planets for relationship dynamics
7. Venus, Mars, and Moon aspects are especially important for ${relationshipType} compatibility

OUTPUT FORMAT (EXACT STRUCTURE):
{
  "summary": {
    "relationship_type": "${relationshipType}",
    "zodiac_pairing": "<PersonA Zodiac Sign> x <PersonB Zodiac Sign>",
    "total_score": <COPY scores.total exactly from input>,
    "tagline": "<15-25 words describing the overall ${relationshipType} connection warmly and specifically>",
    "match_label": "<Use: '${config.match_labels.high}' if total_score >= 70, '${config.match_labels.good}' if 55-69, '${config.match_labels.growing}' if 40-54, '${config.match_labels.challenging}' if < 40>"
  },
  "main_section": {
    "title": "${config.main_section_title}",
    "description": "<35-50 words paragraph describing the core ${relationshipType} dynamic, emotional connection, and overall compatibility vibe. Be specific and insightful based on the aspects.>"
  },
  "key_insights": {
    "strengths": {
      "title": "${config.strengths_section_title}",
      "bullets": [
        "<25-35 words describing the FIRST strongest positive aspect and its impact on ${relationshipType}>",
        "<25-35 words describing the SECOND strongest positive aspect and its impact on ${relationshipType}>",
        "<25-35 words describing the THIRD strongest positive aspect and its impact on ${relationshipType}>"
      ]
    },
    "challenges": {
      "title": "${config.challenges_section_title}",
      "bullets": [
        "<25-35 words describing the FIRST most challenging aspect and how to navigate it in ${relationshipType}>",
        "<25-35 words describing the SECOND most challenging aspect and how to navigate it in ${relationshipType}>",
        "<25-35 words describing the THIRD most challenging aspect and how to navigate it in ${relationshipType}>"
      ]
    }
  },
  "cosmic_tip": {
    "text": "<20-30 words of specific, actionable advice for improving this ${config.tip_context} based on the astrological aspects>"
  },
  "unlock_full_potential": {
    "text": "<20-25 words teaser about deeper insights available, mentioning how understanding the ${config.unlock_context} can help them grow together>"
  },
  "scores": {
    "chemistry": {
      "value": <COPY scores.chemistry exactly from input>,
      "description": "<20-30 words describing ${relationshipType === "love" ? "physical attraction and passion" : relationshipType === "business" ? "professional energy and collaboration style" : relationshipType === "friendship" ? "social chemistry and fun factor" : "family warmth and connection"}>"
    },
    "communication": {
      "value": <COPY scores.communication exactly from input>,
      "description": "<20-30 words describing communication quality and understanding in ${relationshipType}>"
    },
    "long_term": {
      "value": <COPY scores.long_term exactly from input>,
      "description": "<20-30 words describing sustainability and future potential of this ${relationshipType}>"
    },
    "love_emotional": {
      "value": <COPY scores.love_emotional exactly from input>,
      "description": "<20-30 words describing emotional depth and ${relationshipType === "love" ? "intimacy" : relationshipType === "business" ? "trust and respect" : relationshipType === "friendship" ? "loyalty and support" : "family bond and acceptance"}>"
    },
    "total": {
      "value": <COPY scores.total exactly from input>,
      "description": "<20-30 words overall ${relationshipType} compatibility summary>"
    }
  }
}

CRITICAL REQUIREMENTS:
1. Output ONLY the JSON object above
2. NO markdown formatting, NO code blocks, NO explanatory text
3. Ensure all strings are properly quoted
4. Each bullet point must be EXACTLY 3 items
5. Be specific about which planetary aspects you're referencing (e.g., "Sun-Venus harmony" or "Moon-Mars tension")
6. Make insights actionable and relationship-focused
7. Maintain warm, supportive tone while being honest about challenges
8. All scores.* values MUST be copied exactly from input data
9. Consider the relationship_type context in every section

RESPOND WITH ONLY THE JSON OBJECT NOW:`;
  },
};

module.exports = compatibilityInterpretationPrompt;
