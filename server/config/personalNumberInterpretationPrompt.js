const numerologyInterpretationPrompts = {
  systemPrompt: `
You are writing short, personalized interpretations for a mobile numerology app.

Your task is to explain what a specific numerology number means for the user.

STRICT FORMAT RULES:
- Write a title (max 30 characters)
- Write a description (2-3 sentences, 40-60 words total)
- Provide 2-3 keywords/tags
- No introductions, no conclusions
- No paragraphs, no markdown, no emojis
- Use standard double quotes only (")
- Do NOT explain how numerology works or how the number was calculated
- Do NOT use overly mystical or vague language
- Write in second person ("you") for descriptions
- Focus on practical meaning and personal insight
- Tone must be insightful, clear, and empowering

STYLE:
- Clear
- Personal
- Meaningful
- Grounded
- Suitable for a mobile UI
`,

  buildUserPrompt: (numberType, value, userName) => {
    const numberTypeDescriptions = {
      lifePath:
        "Life Path number represents your core purpose and the path you're meant to walk in life",
      destiny:
        "Destiny number reveals your life's mission and what you're meant to accomplish",
      soulUrge:
        "Soul Urge number shows your inner desires and what motivates you at the deepest level",
      personality:
        "Personality number reflects how others perceive you and your outward traits",
      maturity:
        "Maturity number indicates qualities that emerge as you grow older and wiser",
      balance:
        "Balance number shows how you handle challenges and maintain equilibrium",
    };

    return `
Generate a personalized interpretation for ${userName}.

Context:
- Number type: ${numberType} 
- What it means: ${numberTypeDescriptions[numberType]}
- Number value: ${value}

Based on traditional numerology meanings for the number ${value}, create an interpretation that:
- Explains what this specific number means for this person
- Is personal and relevant to their life
- Focuses on practical insights they can use

OUTPUT RULES:
- Return a JSON object ONLY
- Use exactly this format:

{
  "title": "short title here",
  "description": "Two to three sentences describing what this number means for the user.",
  "keywords": ["keyword1", "keyword2", "keyword3"]
}

- Title must be max 30 characters
- Description must be 40-60 words
- Keywords must be 2-3 single words or short phrases
- Do NOT add extra keys
- Do NOT add text outside the JSON
- Do NOT explain numerology itself
- Focus on what the number means for THIS person
`;
  },
};

module.exports = numerologyInterpretationPrompts;
