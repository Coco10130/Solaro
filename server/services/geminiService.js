const { GoogleGenAI } = require("@google/genai");
const config = require("../config");
const prompts = require("../config/horoscopePrompts");
const dailyGuidancePrompts = require("../config/dailyGuidancePrompts");
const normalizeDailyAstro = require("../utils/normalizeDailyAstro");
const mapAstroToDailySignals = require("../utils/mapAstroToDailySignals");
const HttpError = require("../utils/httpErrorUtil");
const cosmicPrompts = require("../config/cosmicTipsPrompts");
const parseGeminiJSON = require("../utils/parseGeminiJSON");

class GeminiService {
  constructor() {
    this.client = new GoogleGenAI({
      apiKey: config.gemini.apiKey,
    });

    this.model = config.gemini.model;
    this.generationConfig = config.gemini.generationConfig;
  }

  async generateHoroscope(userSign, astroData) {
    const normalizedAstro = normalizeDailyAstro(astroData);
    if (!normalizedAstro) {
      throw new HttpError("Failed to normalize astrology data", 400);
    }

    const userPrompt = prompts.buildUserPrompt(userSign, normalizedAstro);

    const response = await this.client.models.generateContent({
      model: this.model,

      systemInstruction: {
        parts: [{ text: prompts.systemPrompt }],
      },

      contents: [
        {
          role: "user",
          parts: [{ text: userPrompt }],
        },
      ],

      generationConfig: this.generationConfig,
    });

    return {
      zodiac_sign: userSign,
      date: normalizedAstro.date,
      horoscope: response.text.trim(),
    };
  }

  async generateCosmicTips(interests) {
    const userPrompt = cosmicPrompts.buildUserPrompt(interests);

    const response = await this.client.models.generateContent({
      model: this.model,
      systemInstruction: {
        parts: [{ text: cosmicPrompts.systemPrompt }],
      },
      contents: [
        {
          role: "user",
          parts: [{ text: userPrompt }],
        },
      ],
      generationConfig: this.generationConfig,
    });

    const rawText = response.text.trim();

    const formatted = parseGeminiJSON(rawText);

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

    const response = await this.client.models.generateContent({
      model: this.model,
      systemInstruction: {
        parts: [{ text: cosmicPrompts.systemPrompt }],
      },
      contents: [
        {
          role: "user",
          parts: [{ text: userPrompt }],
        },
      ],
      generationConfig: this.generationConfig,
    });

    const rawText = response.text.trim();
    const formatted = parseGeminiJSON(rawText);

    return {
      guidance: formatted,
    };
  }
}

module.exports = new GeminiService();
