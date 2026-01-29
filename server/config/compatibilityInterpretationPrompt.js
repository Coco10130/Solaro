const compatibilityInterpretationPrompt = {
  systemPrompt: (relationshipType) => {
    const typeSpecific = {
      love: "Focus on romantic connection, emotional intimacy, passion, and long-term partnership potential.",
      business:
        "Focus on professional synergy, communication efficiency, shared goals, and sustainable collaboration.",
      friendship:
        "Focus on mutual understanding, social compatibility, shared interests, and supportive connection.",
      family:
        "Focus on emotional bonds, understanding, acceptance, and harmonious family dynamics.",
    };

    return `
    You generate UI-safe JSON for a mobile app analyzing ${relationshipType} compatibility.
    ${typeSpecific[relationshipType] || typeSpecific.love}

    ABSOLUTE RULES:
    - Output MUST be valid JSON
    - Output MUST be parsable by JSON.parse
    ... (keep existing rules)
    `;
  },

  buildUserPrompt: (compatibilityResult, relationshipType = "love") => {
    const typeLabels = {
      love: {
        match_labels: {
          high: "Soulmate Match",
          good: "Strong Match",
          growing: "Growing Match",
          challenging: "Challenging Match",
        },
        tip_context: "romantic relationship",
      },
      business: {
        match_labels: {
          high: "Excellent Partnership",
          good: "Strong Collaboration",
          growing: "Developing Synergy",
          challenging: "Requires Effort",
        },
        tip_context: "professional partnership",
      },
      friendship: {
        match_labels: {
          high: "Best Friends",
          good: "Great Friends",
          growing: "Good Friends",
          challenging: "Acquaintances",
        },
        tip_context: "friendship",
      },
      family: {
        match_labels: {
          high: "Deep Family Bond",
          good: "Strong Family Tie",
          growing: "Growing Understanding",
          challenging: "Work in Progress",
        },
        tip_context: "family relationship",
      },
    };

    const labels = typeLabels[relationshipType] || typeLabels.love;

    return `
    Interpret the ${relationshipType} compatibility result below into a UI-ready summary.

    INPUT DATA:
    ${JSON.stringify(compatibilityResult)}

    OUTPUT FORMAT (EXACT STRUCTURE):
    {
      "summary": {
        "relationship_type": "${relationshipType}",
        "zodiac_pairing": "<PersonA Sign> x <PersonB Sign>",
        "total_score": <COPY scores.total exactly>,
        "tagline": "<15-20 words describing overall ${relationshipType} connection warmly>",
        "match_label": "<'${labels.match_labels.high}' if total >= 70, '${labels.match_labels.good}' if 55-69, '${labels.match_labels.growing}' if 40-54, '${labels.match_labels.challenging}' if < 40>"
      },
      "scores": {
        "love_emotional": {
          "value": <COPY scores.love_emotional exactly>,
          "description": "<20-30 words relevant to ${relationshipType}>"
        },
        ... (keep existing structure)
      },
      "cosmic_tip": "<18-25 words of actionable advice for improving this ${labels.tip_context}>"
    }
    
    ... (keep remaining prompt logic)
    `;
  },
};

module.exports = compatibilityInterpretationPrompt;
