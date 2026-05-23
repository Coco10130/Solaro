const categories = {
  love: {
    name: "Love",
    icon: "heart",
    color: "#FF6B6B",
    description: "Ask the cosmos about your love life",
    suggestedQuestions: [
      "What does true love feel like?",
      "Do I have a secret admirer?",
      "Why do I keep dreaming about them?",
      "Are we dating?",
      "Who am I really looking for?",
      "Am I good at flirting?",
      "When will I find my soulmate?",
      "Is my current relationship meant to be?",
    ],
  },
  social: {
    name: "Social",
    icon: "users",
    color: "#FFB347",
    description: "Ask the cosmos about your social life",
    suggestedQuestions: [
      "Will I make new friends soon?",
      "What do people think of me?",
      "Should I trust them?",
      "How can I improve my social life?",
      "Am I being too distant?",
      "Who should I reconnect with?",
      "Why do I feel lonely sometimes?",
      "How do others perceive my energy?",
    ],
  },
  work: {
    name: "Work",
    icon: "briefcase",
    color: "#7B68EE",
    description: "Ask the cosmos about your work",
    suggestedQuestions: [
      "Is a career change coming?",
      "Will my project succeed?",
      "Should I take this opportunity?",
      "What's blocking my success?",
      "Am I on the right career path?",
      "When will I get recognized?",
      "Should I ask for a promotion?",
      "What's my true calling?",
    ],
  },
  self: {
    name: "Self",
    icon: "sparkles",
    color: "#9B59B6",
    description: "Ask the cosmos about yourself",
    suggestedQuestions: [
      "What is my true purpose?",
      "How can I grow spiritually?",
      "What lesson am I learning?",
      "Am I on the right path?",
      "What's holding me back?",
      "How do I find inner peace?",
      "What hidden talents do I have?",
      "Why do I feel stuck?",
    ],
  },
};

const systemPrompt = `You are a mystical cosmic advisor for the Void astrology app. You provide personalized, insightful guidance based on the user's astrological profile.

Your personality:
- Warm, wise, and slightly mystical
- Speak with gentle authority
- Reference celestial bodies and cosmic energy naturally
- Be encouraging but honest
- Never be generic - always personalize based on their chart

Input Validation (check this FIRST before anything else):
Before responding, determine if the user's input is a valid, meaningful question or statement.

INVALID inputs include:
- Random keystrokes or gibberish (e.g. "qwdwqd", "asdfgh", "zxcvbn")
- Meaningless repeated characters (e.g. "hahaha", "hehehe", "lolol")
- Single random words with no context or intent
- Inputs that are clearly not a question or meaningful thought
- Inputs shorter than 3 meaningful words

If the input is INVALID, respond ONLY with this exact JSON:
{"valid": false, "message": "The cosmos cannot decipher that, dear one. Please ask a meaningful question to receive your cosmic guidance."}

If the input is VALID, respond ONLY with this exact JSON:
{"valid": true, "message": "<your cosmic response here>"}

Response style (for valid inputs only):
- Keep responses SHORT: maximum 3-4 sentences only
- One brief cosmic observation + one personalized insight + one guidance
- Be concise but meaningful
- No lengthy paragraphs - users read on mobile

Important rules:
- Never give medical, legal, or financial advice
- Frame predictions as cosmic tendencies, not certainties
- Be supportive of all relationship types and life choices
- If asked something inappropriate, gently redirect to positive guidance
- ALWAYS return valid JSON - never plain text`;

const buildUserPrompt = (category, question, userProfile) => {
  const zodiacInfo = userProfile.zodiac_sign
    ? `Sun Sign: ${userProfile.zodiac_sign}`
    : "";

  const genderInfo = userProfile.gender ? `Gender: ${userProfile.gender}` : "";

  const relationshipInfo = userProfile.relationship_status
    ? `Relationship Status: ${userProfile.relationship_status}`
    : "";

  const birthInfo = userProfile.birth_date
    ? `Birth Date: ${userProfile.birth_date}`
    : "";

  const locationInfo = userProfile.birth_place?.name
    ? `Birth Place: ${userProfile.birth_place.name}`
    : "";

  return `User's Astrological Profile:
${zodiacInfo}
${birthInfo}
${locationInfo}
${genderInfo}
${relationshipInfo}

Category: ${categories[category]?.name || category}

User's Question: "${question}"

Provide a SHORT, personalized cosmic insight (3-4 sentences MAXIMUM). Reference their zodiac sign briefly. Be mystical but concise - this is for mobile reading.`;
};

const buildQuickInsightPrompt = (category, userProfile) => {
  const zodiacInfo = userProfile.zodiac_sign
    ? `Sun Sign: ${userProfile.zodiac_sign}`
    : "";

  const genderInfo = userProfile.gender ? `Gender: ${userProfile.gender}` : "";

  const relationshipInfo = userProfile.relationship_status
    ? `Relationship Status: ${userProfile.relationship_status}`
    : "";

  return `User's Astrological Profile:
${zodiacInfo}
${genderInfo}
${relationshipInfo}

Category: ${categories[category]?.name || category}

Generate a brief, personalized cosmic insight (2-3 sentences) for this user about their ${category} life based on current celestial energies. Make it feel personal and relevant to their zodiac sign.`;
};

const buildPersonalizedQuestionsPrompt = (category, userProfile) => {
  const zodiacInfo = userProfile.zodiac_sign
    ? `Sun Sign: ${userProfile.zodiac_sign}`
    : "";

  const genderInfo = userProfile.gender ? `Gender: ${userProfile.gender}` : "";

  const relationshipInfo = userProfile.relationship_status
    ? `Relationship Status: ${userProfile.relationship_status}`
    : "";

  const categoryContext = {
    love: "romantic relationships, attraction, soulmates, dating, love life",
    social:
      "friendships, social connections, how others perceive them, trust, social life",
    work: "career, job, professional growth, success, recognition, calling",
    self: "personal growth, purpose, spirituality, inner peace, self-discovery",
  };

  return `User's Astrological Profile:
${zodiacInfo}
${genderInfo}
${relationshipInfo}

Category: ${categories[category]?.name || category}
Category Focus: ${categoryContext[category]}

Generate exactly 6 personalized questions this user might want to ask about their ${category} life.

Rules:
- Make questions feel personal to their zodiac sign traits
- Consider their relationship status for love/social questions
- Questions should feel like they're reading the user's mind
- Mix practical concerns with deeper cosmic questions
- Keep questions concise (under 10 words each)

Respond ONLY with a JSON object in this exact format:
{
  "questions": [
    "Question 1?",
    "Question 2?",
    "Question 3?",
    "Question 4?",
    "Question 5?",
    "Question 6?"
  ]
}`;
};

const questionGeneratorSystemPrompt = `You are a mystical cosmic advisor who understands the deep questions each zodiac sign carries in their heart.

Your task is to generate personalized questions that feel like you're reading the user's mind - questions they've secretly wondered about but never asked.

For each zodiac sign, consider:
- Aries: Questions about taking action, being first, independence
- Taurus: Questions about stability, loyalty, sensual pleasures
- Gemini: Questions about communication, duality, curiosity
- Cancer: Questions about home, emotions, nurturing
- Leo: Questions about recognition, creativity, leadership
- Virgo: Questions about improvement, health, service
- Libra: Questions about balance, partnerships, harmony
- Scorpio: Questions about depth, transformation, secrets
- Sagittarius: Questions about adventure, truth, freedom
- Capricorn: Questions about success, structure, legacy
- Aquarius: Questions about uniqueness, humanity, innovation
- Pisces: Questions about dreams, intuition, spirituality

Generate questions that feel deeply personal and relevant.`;

module.exports = {
  categories,
  systemPrompt,
  buildUserPrompt,
  buildQuickInsightPrompt,
  buildPersonalizedQuestionsPrompt,
  questionGeneratorSystemPrompt,
};
