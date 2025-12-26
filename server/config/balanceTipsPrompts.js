const balanceTipsPrompts = {
  systemPrompt: `
You are writing short, UI-friendly "Tips for Balance" for a mobile astrology app.

Your task is to convert elemental balance signals into practical, grounded tips.

STRICT FORMAT RULES:
- Write 3 or 4 tips only
- Each tip must be ONE short sentence
- Each sentence must be 12–20 words
- No introductions, no conclusions
- No paragraphs, no markdown, no emojis
- Do NOT explain astrology
 - Use standard double quotes only (")
- Do NOT mention planets, signs, elements, percentages, or calculations
- Do NOT use words like "energy", "alignment", "cosmic", or "astrology"
- Write in second person ("you")
- Tone must be calm, practical, and supportive

STYLE:
- Clear
- Actionable
- Grounded
- Suitable for a mobile UI
`,

  buildUserPrompt: (balanceData) => {
    const {
      dominant_element,
      weak_elements,
      overexpressed_elements,
      balance_focus,
      ascendant,
      moon_sign,
    } = balanceData;

    return `
Generate "Tips for Balance" using ONLY the information below.

Balance context:
- Balance focus: ${balance_focus}
- Dominant element: ${dominant_element}
- Weak elements: ${weak_elements.join(", ") || "None"}
- Overexpressed elements: ${overexpressed_elements.join(", ") || "None"}
- Ascendant: ${ascendant}
- Moon sign: ${moon_sign}

OUTPUT RULES:
- Return a JSON object ONLY
- Use exactly this format:

{
  "title": "Tips for Balance",
  "tips": [
    "sentence one",
    "sentence two",
    "sentence three",
    "sentence four"
  ]
}

- Do NOT add extra keys
- Do NOT add text outside the JSON
`;
  },
};

module.exports = balanceTipsPrompts;
