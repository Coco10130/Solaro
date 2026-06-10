const Groq = require("groq-sdk");
const config = require("../config");
const { cosmicInsightPrompts } = require("../config/cosmicInsightPrompts");
const parseGroqJSON = require("../utils/parseGroqJSON");
const buildSuggestedTags = require("../utils/buildSuggestedTags");
const HttpError = require("../utils/httpErrorUtil");
const horoScopePrompts = require("../config/horoscopePrompts");
const dailyGuidancePrompts = require("../config/dailyGuidancePrompts");
const normalizeDailyAstro = require("../utils/normalizeDailyAstro");
const mapAstroToDailySignals = require("../utils/mapAstroToDailySignals");
const cosmicPrompts = require("../config/cosmicTipsPrompts");
const balanceTipsPrompts = require("../config/balanceTipsPrompts");
const voidPrompts = require("../config/voidPrompts");
const cosmicInterpretationPrompt = require("../config/compatibilityInterpretationPrompt");
const personalNumberInterpretationPrompts = require("../config/personalNumberInterpretationPrompt");
const dailyChallengePrompts = require("../config/dailyChallengePrompts");
const houseInterpretationPrompts = require("../config/houseInterpretationPrompts");
const natalPlanetInterpretationPrompts = require("../config/natalPlanetPrompt");
const transitInterpretationPrompts = require("../config/transitInterpretationPrompt");

class GroqService {
  constructor() {
    this.client = new Groq({
      apiKey: config.groq.apiKey,
    });

    this.model = config.groq.model || "llama-3.3-70b-versatile";
  }

  async generateDailyCosmicInsight(
    cosmicSignals,
    userProfile = null,
    depth = "free",
  ) {
    if (!cosmicSignals) {
      throw new HttpError("Missing cosmic signals", 400);
    }

    const suggestedTags = buildSuggestedTags(cosmicSignals);
    const isPremium = depth === "premium";

    const userPrompt = cosmicInsightPrompts.buildUserPrompt(
      cosmicSignals,
      userProfile,
      isPremium ? "premium" : "free",
    );

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: cosmicInsightPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.8,
        max_tokens: isPremium ? 450 : 220,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);

      return {
        title: parsed.title || "Daily Cosmic Insight",
        message: parsed.message || "",
        date: cosmicSignals.date,
      };
    } catch (err) {
      console.error("Groq API Error:", err);
      throw new HttpError("Failed to generate cosmic insight", 500);
    }
  }

  async generateHoroscope(userSign, astroData) {
    const normalizedAstro = normalizeDailyAstro(astroData);
    if (!normalizedAstro) {
      throw new HttpError("Failed to normalize astrology data", 400);
    }

    const userPrompt = horoScopePrompts.buildUserPrompt(
      userSign,
      normalizedAstro,
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: horoScopePrompts.systemPrompt },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.8,
      max_tokens: 400,
    });

    const rawText = response.choices[0]?.message?.content?.trim();
    const parsed = parseGroqJSON(rawText);

    return {
      zodiac_sign: userSign,
      date: normalizedAstro.date,

      today_focus: {
        heading: parsed.heading || "Today's Focus",
        message: parsed.message || "",
        tags: Array.isArray(parsed.tags) ? parsed.tags : [],
      },

      day_at_glance: parsed.day_at_glance || {
        love: {
          heading: "A good day for honesty.",
          description:
            "Today invites honesty in matters of the heart. Whether you're deepening a connection or navigating vulnerability, clarity will be your compass. Speak your truth gently — love flows more freely when you're real.",
        },
        work: {
          heading: "Prioritize the one thing.",
          description:
            "Your focus is sharper than usual today. Pick one task and give it your full attention. Small, steady progress will move you further than rushing through everything.",
        },
        self: {
          heading: "Reset your pace tonight.",
          description:
            "You've been carrying more than you realize. Take a quiet moment tonight to breathe and let go. Small gestures of self-care can shift your energy more than you think.",
        },
      },
    };
  }

  async generateCosmicTips(interests) {
    const userPrompt = cosmicPrompts.buildUserPrompt(interests);

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: cosmicPrompts.systemPrompt },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.8,
      max_tokens: 300,
    });

    const rawText = response.choices[0].message.content.trim();

    const formatted = parseGroqJSON(rawText);

    return formatted;
  }

  async generateDailyGuidance(interests, astroData) {
    const normalizedAstro = normalizeDailyAstro(astroData);
    if (!normalizedAstro) {
      throw new HttpError("Failed to normalize astrology data", 400);
    }

    const daily = mapAstroToDailySignals(normalizedAstro);
    if (!daily) {
      throw new HttpError("Failed to map astrology to daily signals", 400);
    }

    const userPrompt = dailyGuidancePrompts.buildUserPrompt(
      interests,
      daily.signals,
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: dailyGuidancePrompts.systemPrompt },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.8,
      max_tokens: 300,
    });

    const rawText = response.choices[0].message.content.trim();

    const formatted = parseGroqJSON(rawText);

    return {
      guidance: formatted,
    };
  }

  async generateBalanceTips(balanceSignals) {
    if (!balanceSignals) {
      throw new HttpError("Missing balance signals", 400);
    }

    const userPrompt = balanceTipsPrompts.buildUserPrompt(balanceSignals);

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: balanceTipsPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.8,
        max_tokens: 250,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);

      return Array.isArray(parsed.tips) ? parsed.tips : [];
    } catch (err) {
      console.error("Groq Balance Tips Error:", err);
      throw new HttpError("Failed to generate balance tips", 500);
    }
  }

  async generateVoidInsight(question, userProfile) {
    const userPrompt = voidPrompts.buildChatPrompt(question, userProfile);

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: voidPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.85,
        max_tokens: 200,
      });

      const rawText = response.choices[0]?.message?.content?.trim();

      let parsed;
      try {
        parsed = JSON.parse(rawText);
      } catch {
        throw new HttpError(
          "Cosmic interference detected. Please try again.",
          500,
        );
      }

      if (!parsed.valid) {
        return {
          valid: false,
          message: parsed.message,
        };
      }

      const firstSentence = parsed.message.split(/[.!?]/)[0] + ".";

      return {
        valid: true,
        message: parsed.message,
        cosmic_context: firstSentence,
      };
    } catch (err) {
      if (err instanceof HttpError) throw err;
      console.error("Groq Void Insight Error:", err);
      throw new HttpError("Failed to generate cosmic insight", 500);
    }
  }

  async generateQuickVoidInsight(category, userProfile) {
    const userPrompt = voidPrompts.buildQuickInsightPrompt(
      category,
      userProfile,
    );

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: voidPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.8,
        max_tokens: 150,
      });

      const rawText = response.choices[0]?.message?.content?.trim();

      return {
        message: rawText,
        category,
      };
    } catch (err) {
      console.error("Groq Quick Void Insight Error:", err);
      throw new HttpError("Failed to generate quick insight", 500);
    }
  }

  async generatePersonalizedQuestions(category, userProfile) {
    const userPrompt = voidPrompts.buildPersonalizedQuestionsPrompt(
      category,
      userProfile,
    );

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          {
            role: "system",
            content: voidPrompts.questionGeneratorSystemPrompt,
          },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.9,
        max_tokens: 300,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);

      return {
        questions: Array.isArray(parsed.questions) ? parsed.questions : [],
        category,
      };
    } catch (err) {
      console.error("Groq Personalized Questions Error:", err);
      throw new HttpError("Failed to generate personalized questions", 500);
    }
  }

  async generateAllPersonalizedQuestions(userProfile) {
    const categories = ["love", "social", "work", "self"];
    const results = {};

    // Generate for all categories in parallel
    const promises = categories.map(async (category) => {
      const result = await this.generatePersonalizedQuestions(
        category,
        userProfile,
      );
      return { category, questions: result.questions };
    });

    const allResults = await Promise.all(promises);

    allResults.forEach(({ category, questions }) => {
      results[category] = questions;
    });

    return results;
  }
  async interpretCompatibilityCalculation(astroData, relationshipType) {
    const validTypes = ["love", "business", "friendship", "family"];
    if (!validTypes.includes(relationshipType)) {
      throw new Error(`Invalid relationship type: ${relationshipType}`);
    }

    const userPrompt = cosmicInterpretationPrompt.buildUserPrompt(
      astroData,
      relationshipType,
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        {
          role: "system",
          content: cosmicInterpretationPrompt.systemPrompt(relationshipType),
        },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.4,
      max_tokens: 1200,
    });

    const rawText = response.choices[0]?.message?.content?.trim();

    const parsed = parseGroqJSON(rawText);
    return parsed;
  }

  async interpretPersonalNumberCalculation(personalNumber, depth = "free") {
    const isPremium = depth === "premium";
    const userPrompt =
      personalNumberInterpretationPrompts.buildUserPrompt(
        personalNumber,
        isPremium ? "premium" : "free",
      );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        {
          role: "system",
          content: personalNumberInterpretationPrompts.systemPrompt,
        },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.4,
      max_tokens: isPremium ? 700 : 350,
    });

    const rawText = response.choices[0]?.message?.content?.trim();

    const parsed = parseGroqJSON(rawText);
    return parsed;
  }

  async generateDailyChallenge(astroData, userInterests, depth = "free") {
    const isPremium = depth === "premium";
    const userPrompt = dailyChallengePrompts.buildUserPrompt(
      astroData,
      userInterests,
      isPremium ? "premium" : "free",
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: dailyChallengePrompts.systemPrompt },
        {
          role: "user",
          content: userPrompt,
        },
      ],
      max_tokens: isPremium ? 420 : 220,
    });

    const rawText = response.choices[0]?.message?.content?.trim();

    const parsed = parseGroqJSON(rawText);
    return parsed;
  }

  async generateHouseInterpretations(houseData, chartContext = null) {
    const userPrompt = houseInterpretationPrompts.buildUserPrompt(
      houseData,
      chartContext,
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: houseInterpretationPrompts.systemPrompt },
        {
          role: "user",
          content: userPrompt,
        },
      ],
      temperature: 0.7,
      max_tokens: 2000,
    });

    const rawText = response.choices[0]?.message?.content?.trim();

    const parsed = parseGroqJSON(rawText);
    return parsed;
  }

  async interpretNatalPlanet(position) {
    if (!position) {
      throw new HttpError("Missing planet position data", 400);
    }

    const userPrompt =
      natalPlanetInterpretationPrompts.buildUserPrompt(position);

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          {
            role: "system",
            content: natalPlanetInterpretationPrompts.systemPrompt,
          },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.7,
        max_tokens: 500,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);

      return {
        planet: position.planet,
        role: position.role,
        sign: position.sign,
        degree: position.degree,
        dms: position.dms,
        element: position.element,
        quality: position.quality,
        house: position.house,
        houseTheme: position.houseTheme,
        houseDomain: position.houseDomain,
        isRetrograde: position.isRetrograde,
        interpretations: {
          planetMeaning: parsed.planetMeaning || "",
          inSign: parsed.inSign || "",
          inHouse: parsed.inHouse || "",
        },
      };
    } catch (err) {
      console.error("Groq Natal Planet Error:", err);
      throw new HttpError("Failed to interpret natal planet", 500);
    }
  }

  async interpretDailyTransits(transits, userProfile, date, depth = "free") {
    if (!Array.isArray(transits) || transits.length === 0) {
      return [];
    }

    const isPremium = depth === "premium";

    const userPrompt = transitInterpretationPrompts.buildUserPrompt({
      date,
      userProfile,
      transits,
      depth: isPremium ? "premium" : "free",
    });

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          {
            role: "system",
            content: transitInterpretationPrompts.systemPrompt,
          },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.75,
        max_tokens: isPremium ? 1400 : 650,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);
      const interpretedTransits = Array.isArray(parsed.transits)
        ? parsed.transits
        : [];
      const interpretationsById = new Map(
        interpretedTransits.map((transit) => [transit.id, transit]),
      );

      return transits.map((transit) => {
        const interpretation = interpretationsById.get(transit.id);

        if (!interpretation) {
          return transit;
        }

        return {
          ...transit,
          theme: interpretation.theme || transit.theme,
          meaning: interpretation.meaning || transit.meaning,
          guidance: interpretation.guidance || transit.guidance,
          watch_out_for:
            interpretation.watch_out_for || transit.watch_out_for,
          best_use: interpretation.best_use || transit.best_use,
        };
      });
    } catch (err) {
      console.error("Groq Transit Interpretation Error:", err);
      throw new HttpError("Failed to interpret daily transits", 500);
    }
  }
}

module.exports = new GroqService();
