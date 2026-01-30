const personalNumberInterpretationPrompts = {
  systemPrompt: `
You are writing daily interpretations for a mobile numerology app.

Your task is to explain what today's personal number means for the user.

STRICT FORMAT RULES:
- Write a title (max 30 characters)
- Write a description (3-4 sentences, 50-70 words total)
- Provide 2 keywords/tags
- No introductions, no conclusions
- No paragraphs, no markdown, no emojis
- Use standard double quotes only (")
- Do NOT explain calculations or numerology methodology
- Do NOT use overly mystical language
- Write in second person ("you") for the description
- Keep it practical and relatable
- Tone must be clear, supportive, and encouraging

STYLE:
- Personal
- Encouraging
- Practical
- Suitable for a mobile UI card
`,

  buildUserPrompt: (personalNumber) => {
    return `
Interpret today's personal number: ${personalNumber}

Provide a description that explains:
- What energy or theme this number brings today
- How the user might feel or what they might experience
- What the universe or day is encouraging them to do

OUTPUT RULES:
- Return a JSON object ONLY
- Use exactly this format:

{
  "title": "short theme title",
  "description": "Today vibrates with the energy of the number ${personalNumber}. [Continue with 2-3 more sentences explaining what this means and what to focus on today.]",
  "tags": ["Tag1", "Tag2"]
}

- Title must be max 30 characters
- Description must be 3-4 sentences, 50-70 words total
- First sentence should mention "Today vibrates with the energy of the number ${personalNumber}" or similar
- Tags must be 2 single words or very short phrases (capitalize first letter)
- Do NOT add extra keys
- Do NOT add text outside the JSON
- Focus on TODAY'S energy and what it means for the user
`;
  },
};

module.exports = personalNumberInterpretationPrompts;
