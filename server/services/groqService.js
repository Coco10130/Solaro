const Groq = require("groq-sdk");
const config = require("../config");
const cosmicInsightPrompts = require("../config/cosmicInsightPrompts");
const parseGroqJSON = require("../utils/parseGroqJSON");
const buildSuggestedTags = require("../utils/buildSuggestedTags");
const HttpError = require("../utils/httpError");
const horoScopePrompts = require("../config/horoscopePrompts");
const dailyGuidancePrompts = require("../config/dailyGuidancePrompts");
const normalizeDailyAstro = require("../utils/normalizeDailyAstro");
const mapAstroToDailySignals = require("../utils/mapAstroToDailySignals");
const cosmicPrompts = require("../config/cosmicTipsPrompts");
const balanceTipsPrompts = require("../config/balanceTipsPrompts");
const voidPrompts = require("../config/voidPrompts");

class GroqService {
  constructor() {
    this.client = new Groq({
      apiKey: config.groq.apiKey,
    });

    this.model = config.groq.model || "llama-3.3-70b-versatile";
  }

  async generateDailyCosmicInsight(cosmicSignals, userProfile = null) {
    if (!cosmicSignals) {
      throw new HttpError("Missing cosmic signals", 400);
    }

    const suggestedTags = buildSuggestedTags(cosmicSignals);

    const userPrompt = cosmicInsightPrompts.buildUserPrompt(
      cosmicSignals,
      userProfile
    );

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: cosmicInsightPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.8,
        max_tokens: 300,
      });

      const rawText = response.choices[0]?.message?.content?.trim();
      const parsed = parseGroqJSON(rawText);

      return {
        title: parsed.title || "Daily Cosmic Insight",
        message: parsed.message || "",
        tags:
          Array.isArray(parsed.tags) && parsed.tags.length === 2
            ? parsed.tags
            : suggestedTags.slice(0, 2),
        date: cosmicSignals.date,
        moon_phase: cosmicSignals.moon_phase,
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
      normalizedAstro
    );

    const response = await this.client.chat.completions.create({
      model: this.model,
      messages: [
        { role: "system", content: horoScopePrompts.systemPrompt },
        { role: "user", content: userPrompt },
      ],
      temperature: 0.8,
      max_tokens: 300,
    });

    return {
      zodiac_sign: userSign,
      date: normalizedAstro.date,
      horoscope: response.choices[0]?.message?.content?.trim(),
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
      daily.signals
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
        temperature: 0.7,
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
  // ============================================
  // VOID INSIGHT METHODS
  // ============================================

  /**
   * Generate personalized Void insight based on user question
   * @param {string} category - love, social, work, or self
   * @param {string} question - User's question
   * @param {object} userProfile - User's astrological profile
   */
  async generateVoidInsight(category, question, userProfile) {
    const userPrompt = voidPrompts.buildUserPrompt(
      category,
      question,
      userProfile
    );

    try {
      const response = await this.client.chat.completions.create({
        model: this.model,
        messages: [
          { role: "system", content: voidPrompts.systemPrompt },
          { role: "user", content: userPrompt },
        ],
        temperature: 0.85,
        max_tokens: 150, // Reduced from 500 for shorter responses
      });

      const rawText = response.choices[0]?.message?.content?.trim();

      // Extract cosmic context (first sentence or key phrase)
      const firstSentence = rawText.split(/[.!?]/)[0] + ".";

      return {
        message: rawText,
        cosmic_context: firstSentence,
        category,
      };
    } catch (err) {
      console.error("Groq Void Insight Error:", err);
      throw new HttpError("Failed to generate cosmic insight", 500);
    }
  }

  /**
   * Generate quick insight for category (shorter response)
   * @param {string} category - love, social, work, or self
   * @param {object} userProfile - User's astrological profile
   */
  async generateQuickVoidInsight(category, userProfile) {
    const userPrompt = voidPrompts.buildQuickInsightPrompt(
      category,
      userProfile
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

  /**
   * Generate personalized questions for a category based on user's profile
   * @param {string} category - love, social, work, or self
   * @param {object} userProfile - User's astrological profile
   */
  async generatePersonalizedQuestions(category, userProfile) {
    const userPrompt = voidPrompts.buildPersonalizedQuestionsPrompt(
      category,
      userProfile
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

  /**
   * Generate personalized questions for ALL categories at once
   * @param {object} userProfile - User's astrological profile
   */
  async generateAllPersonalizedQuestions(userProfile) {
    const categories = ["love", "social", "work", "self"];
    const results = {};

    // Generate for all categories in parallel
    const promises = categories.map(async (category) => {
      const result = await this.generatePersonalizedQuestions(
        category,
        userProfile
      );
      return { category, questions: result.questions };
    });

    const allResults = await Promise.all(promises);

    allResults.forEach(({ category, questions }) => {
      results[category] = questions;
    });

    return results;
  }
}

module.exports = new GroqService();
