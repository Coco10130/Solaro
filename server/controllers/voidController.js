const UserDetails = require("../models/userDetailsModel");
const VoidInsight = require("../models/voidInsightModel");
// const VoidQuestions = require("../models/voidQuestionsModel");
// const VoidSavedInsight = require("../models/voidSavedInsightModel");
const groqService = require("../services/groqService");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");
// const voidPrompts = require("../config/voidPrompts");
const { DateTime } = require("luxon");

const FREE_DAILY_QUESTION_LIMIT = 3;

// const getCategories = async (req, res) => {
//   try {
//     const categories = Object.entries(voidPrompts.categories).map(
//       ([key, value]) => ({
//         id: key,
//         name: value.name,
//         icon: value.icon,
//         color: value.color,
//         description: value.description,
//         suggested_questions: value.suggestedQuestions,
//       }),
//     );

//     return res.status(200).json({
//       success: true,
//       data: categories,
//     });
//   } catch (error) {
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const getCategoryQuestions = async (req, res) => {
//   try {
//     const { category } = req.params;

//     const categoryData = voidPrompts.categories[category.toLowerCase()];

//     if (!categoryData) {
//       throw new HttpError(
//         "Invalid category. Use: love, social, work, or self",
//         400,
//       );
//     }

//     return res.status(200).json({
//       success: true,
//       data: {
//         _id: category._id,
//         category: category.toLowerCase(),
//         name: categoryData.name,
//         description: categoryData.description,
//         questions: categoryData.suggestedQuestions,
//         personalized: false,
//       },
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const getPersonalizedQuestions = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { category, timezone } = req.body;

//     if (!category) throw new HttpError("Category is required", 400);
//     if (!timezone) throw new HttpError("Timezone is required", 400);

//     const validCategories = ["love", "social", "work", "self"];
//     if (!validCategories.includes(category.toLowerCase())) {
//       throw new HttpError(
//         "Invalid category. Use: love, social, work, or self",
//         400,
//       );
//     }

//     const userDetails = await UserDetails.findOne({ user_id: userId });
//     if (!userDetails) {
//       throw new HttpError("User profile not found", 404);
//     }

//     const localDate = DateTime.now().setZone(timezone).toISODate();

//     const cached = await VoidQuestions.findOne({
//       user_id: userId,
//       local_date: localDate,
//     });

//     if (cached && cached.questions[category.toLowerCase()]?.length > 0) {
//       return res.status(200).json({
//         success: true,
//         cached: true,
//         data: {
//           category: category.toLowerCase(),
//           name: voidPrompts.categories[category.toLowerCase()].name,
//           description:
//             voidPrompts.categories[category.toLowerCase()].description,
//           questions: cached.questions[category.toLowerCase()],
//           personalized: true,
//         },
//       });
//     }

//     const result = await groqService.generatePersonalizedQuestions(
//       category.toLowerCase(),
//       {
//         zodiac_sign: userDetails.zodiac_sign,
//         gender: userDetails.gender,
//         relationship_status: userDetails.relationship_status,
//       },
//     );

//     await VoidQuestions.findOneAndUpdate(
//       { user_id: userId, local_date: localDate },
//       { $set: { [`questions.${category.toLowerCase()}`]: result.questions } },
//       { upsert: true, new: true },
//     );

//     return res.status(200).json({
//       success: true,
//       cached: false,
//       data: {
//         category: category.toLowerCase(),
//         name: voidPrompts.categories[category.toLowerCase()].name,
//         description: voidPrompts.categories[category.toLowerCase()].description,
//         questions: result.questions,
//         personalized: true,
//       },
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const getAllPersonalizedQuestions = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { timezone, refresh = false } = req.body;

//     if (!timezone) throw new HttpError("Timezone is required", 400);

//     const userDetails = await UserDetails.findOne({ user_id: userId });
//     if (!userDetails) {
//       throw new HttpError("User profile not found", 404);
//     }

//     const localDate = DateTime.now().setZone(timezone).toISODate();

//     if (refresh) {
//       await VoidQuestions.deleteOne({
//         user_id: userId,
//         local_date: localDate,
//       });
//     }

//     const cached = await VoidQuestions.findOne({
//       user_id: userId,
//       local_date: localDate,
//     });

//     const allCached =
//       cached &&
//       cached.questions.love?.length > 0 &&
//       cached.questions.social?.length > 0 &&
//       cached.questions.work?.length > 0 &&
//       cached.questions.self?.length > 0;

//     if (allCached && !refresh) {
//       const categories = ["love", "social", "work", "self"].map((cat) => ({
//         category: cat,
//         name: voidPrompts.categories[cat].name,
//         icon: voidPrompts.categories[cat].icon,
//         color: voidPrompts.categories[cat].color,
//         description: voidPrompts.categories[cat].description,
//         questions: cached.questions[cat],
//       }));

//       return res.status(200).json({
//         success: true,
//         cached: true,
//         date: localDate,
//         user_zodiac: userDetails.zodiac_sign,
//         data: categories,
//       });
//     }

//     const allQuestions = await groqService.generateAllPersonalizedQuestions({
//       zodiac_sign: userDetails.zodiac_sign,
//       gender: userDetails.gender,
//       relationship_status: userDetails.relationship_status,
//     });

//     await VoidQuestions.findOneAndUpdate(
//       { user_id: userId, local_date: localDate },
//       { $set: { questions: allQuestions } },
//       { upsert: true, new: true },
//     );

//     const categories = ["love", "social", "work", "self"].map((cat) => ({
//       category: cat,
//       name: voidPrompts.categories[cat].name,
//       icon: voidPrompts.categories[cat].icon,
//       color: voidPrompts.categories[cat].color,
//       description: voidPrompts.categories[cat].description,
//       questions: allQuestions[cat],
//     }));

//     return res.status(200).json({
//       success: true,
//       cached: false,
//       date: localDate,
//       user_zodiac: userDetails.zodiac_sign,
//       data: categories,
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

const askQuestion = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { question, timezone } = req.body;

    if (!question) throw new HttpError("Question is required", 400);
    if (!timezone) throw new HttpError("Timezone is required", 400);

    const userDetails = await UserDetails.findOne({ user_id: userId });

    if (!userDetails) {
      throw new HttpError(
        "User profile not found. Please complete your profile first.",
        404,
      );
    }

    const localDate = DateTime.now().setZone(timezone).toISODate();

    if (!localDate) {
      throw new HttpError("Invalid timezone", 400);
    }

    const isFreeUser =
      userDetails.subscription_tier === "free" ||
      userDetails.subscription_status !== "active";

    if (isFreeUser) {
      const todayQuestionCount = await VoidInsight.countDocuments({
        user_id: userId,
        local_date: localDate,
      });

      if (todayQuestionCount >= FREE_DAILY_QUESTION_LIMIT) {
        throw new HttpError(
          "You have reached your free daily question limit. Please upgrade to continue asking questions.",
          403,
        );
      }
    }

    const insight = await groqService.generateVoidInsight(question, {
      zodiac_sign: userDetails.zodiac_sign,
      gender: userDetails.gender,
      relationship_status: userDetails.relationship_status,
      birth_date: userDetails.birth_date,
      birth_place: userDetails.birth_place,
    });

    // Don't save gibberish to history
    if (!insight.valid) {
      return res.status(422).json({
        success: false,
        errorMessage: insight.message,
      });
    }

    const savedInsight = await VoidInsight.create({
      user_id: userId,
      question,
      insight: insight.message,
      local_date: localDate,
    });

    return res.status(200).json({
      success: true,
      data: {
        _id: savedInsight._id,
        question,
        insight: insight.message,
        cosmic_context: insight.cosmic_context,
        date: localDate,
      },
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        errorMessage: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      serverError: error.message,
    });
  }
};

// const getQuickInsight = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { category, timezone } = req.body;

//     if (!category) throw new HttpError("Category is required", 400);
//     if (!timezone) throw new HttpError("Timezone is required", 400);

//     const validCategories = ["love", "social", "work", "self"];
//     if (!validCategories.includes(category.toLowerCase())) {
//       throw new HttpError(
//         "Invalid category. Use: love, social, work, or self",
//         400,
//       );
//     }

//     const userDetails = await UserDetails.findOne({ user_id: userId });

//     if (!userDetails) {
//       throw new HttpError(
//         "User profile not found. Please complete your profile first.",
//         404,
//       );
//     }

//     const localDate = DateTime.now().setZone(timezone).toISODate();

//     const cached = await VoidInsight.findOne({
//       user_id: userId,
//       category: category.toLowerCase(),
//       local_date: localDate,
//       question: "__quick_insight__",
//     });

//     if (cached) {
//       return res.status(200).json({
//         success: true,
//         cached: true,
//         data: {
//           category: category.toLowerCase(),
//           insight: cached.insight,
//           date: localDate,
//         },
//       });
//     }

//     const insight = await groqService.generateQuickVoidInsight(
//       category.toLowerCase(),
//       {
//         zodiac_sign: userDetails.zodiac_sign,
//         gender: userDetails.gender,
//         relationship_status: userDetails.relationship_status,
//       },
//     );

//     await VoidInsight.create({
//       user_id: userId,
//       category: category.toLowerCase(),
//       question: "__quick_insight__",
//       insight: insight.message,
//       local_date: localDate,
//     });

//     return res.status(200).json({
//       success: true,
//       cached: false,
//       data: {
//         category: category.toLowerCase(),
//         insight: insight.message,
//         date: localDate,
//       },
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

const getInsightHistory = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;
    const { limit = 20 } = req.query;

    const query = {
      user_id: userId,
      question: { $ne: "__quick_insight__" },
    };

    // if (category) {
    //   const validCategories = ["love", "social", "work", "self"];
    //   if (!validCategories.includes(category.toLowerCase())) {
    //     throw new HttpError(
    //       "Invalid category. Use: love, social, work, or self",
    //       400,
    //     );
    //   }
    //   query.category = category.toLowerCase();
    // }

    const history = await VoidInsight.find(query)
      .sort({ created_at: -1 })
      .limit(parseInt(limit))
      .lean();

    const formattedHistory = history.map((item) => ({
      _id: item._id,
      // category: item.category,
      question: item.question,
      insight: item.insight,
      date: item.local_date,
      created_at: item.created_at,
    }));

    return res.status(200).json({
      success: true,
      data: formattedHistory,
      total: formattedHistory.length,
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({ errorMessage: error.message });
    }
    return res.status(500).json({ serverError: error.message });
  }
};

// const getTodayInsights = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { timezone } = req.body;

//     if (!timezone) throw new HttpError("Timezone is required", 400);

//     const localDate = DateTime.now().setZone(timezone).toISODate();

//     const userDetails = await UserDetails.findOne({ user_id: userId });

//     if (!userDetails) {
//       throw new HttpError("User profile not found", 404);
//     }

//     const categories = ["love", "social", "work", "self"];
//     const insights = [];

//     for (const category of categories) {
//       let cached = await VoidInsight.findOne({
//         user_id: userId,
//         category,
//         local_date: localDate,
//         question: "__quick_insight__",
//       });

//       if (cached) {
//         insights.push({
//           category,
//           name: voidPrompts.categories[category].name,
//           icon: voidPrompts.categories[category].icon,
//           color: voidPrompts.categories[category].color,
//           insight: cached.insight,
//           cached: true,
//         });
//       } else {
//         const insight = await groqService.generateQuickVoidInsight(category, {
//           zodiac_sign: userDetails.zodiac_sign,
//           gender: userDetails.gender,
//           relationship_status: userDetails.relationship_status,
//         });

//         await VoidInsight.create({
//           user_id: userId,
//           category,
//           question: "__quick_insight__",
//           insight: insight.message,
//           local_date: localDate,
//         });

//         insights.push({
//           category,
//           name: voidPrompts.categories[category].name,
//           icon: voidPrompts.categories[category].icon,
//           color: voidPrompts.categories[category].color,
//           insight: insight.message,
//           cached: false,
//         });
//       }
//     }

//     return res.status(200).json({
//       success: true,
//       date: localDate,
//       data: insights,
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const saveInsight = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { insight_id, question, insight, category, timezone } = req.body;

//     if (!timezone) throw new HttpError("Timezone is required", 400);

//     const localDate = DateTime.now().setZone(timezone).toISODate();

//     // Option 1: Save by insight_id (from history)
//     if (insight_id) {
//       const existingInsight = await VoidInsight.findOne({
//         _id: insight_id,
//         user_id: userId,
//       });

//       if (!existingInsight) {
//         throw new HttpError("Insight not found", 404);
//       }

//       // Check if already saved
//       const alreadySaved = await VoidSavedInsight.findOne({
//         user_id: userId,
//         original_insight_id: insight_id,
//       });

//       if (alreadySaved) {
//         return res.status(200).json({
//           success: true,
//           message: "Already saved",
//           data: {
//             _id: alreadySaved._id,
//             question: alreadySaved.question,
//             insight: alreadySaved.insight,
//             category: alreadySaved.category,
//             saved_date: alreadySaved.saved_date,
//           },
//         });
//       }

//       const saved = await VoidSavedInsight.create({
//         user_id: userId,
//         original_insight_id: insight_id,
//         category: existingInsight.category,
//         question: existingInsight.question,
//         insight: existingInsight.insight,
//         saved_date: localDate,
//       });

//       return res.status(201).json({
//         success: true,
//         message: "Insight saved successfully",
//         data: {
//           _id: saved._id,
//           question: saved.question,
//           insight: saved.insight,
//           category: saved.category,
//           saved_date: saved.saved_date,
//         },
//       });
//     }

//     // Option 2: Save with full data (from ask response)
//     if (!question)
//       throw new HttpError("Question or insight_id is required", 400);
//     if (!insight) throw new HttpError("Insight is required", 400);
//     if (!category) throw new HttpError("Category is required", 400);

//     const validCategories = ["love", "social", "work", "self"];
//     if (!validCategories.includes(category.toLowerCase())) {
//       throw new HttpError("Invalid category", 400);
//     }

//     const existing = await VoidSavedInsight.findOne({
//       user_id: userId,
//       question: question,
//     });

//     if (existing) {
//       return res.status(200).json({
//         success: true,
//         message: "Already saved",
//         data: {
//           _id: existing._id,
//           question: existing.question,
//           insight: existing.insight,
//           category: existing.category,
//           saved_date: existing.saved_date,
//         },
//       });
//     }

//     const saved = await VoidSavedInsight.create({
//       user_id: userId,
//       category: category.toLowerCase(),
//       question,
//       insight,
//       saved_date: localDate,
//     });

//     return res.status(201).json({
//       success: true,
//       message: "Insight saved successfully",
//       data: {
//         _id: saved._id,
//         question: saved.question,
//         insight: saved.insight,
//         category: saved.category,
//         saved_date: saved.saved_date,
//       },
//     });
//   } catch (error) {
//     if (error.code === 11000) {
//       return res.status(200).json({
//         success: true,
//         message: "Already saved",
//       });
//     }
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const unsaveInsight = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { id } = req.params;

//     const deleted = await VoidSavedInsight.findOneAndDelete({
//       _id: id,
//       user_id: userId,
//     });

//     if (!deleted) {
//       throw new HttpError("Saved insight not found", 404);
//     }

//     return res.status(200).json({
//       success: true,
//       message: "Insight removed from saved",
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const getSavedInsights = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { category } = req.query;

//     const query = { user_id: userId };

//     if (category) {
//       const validCategories = ["love", "social", "work", "self"];
//       if (!validCategories.includes(category.toLowerCase())) {
//         throw new HttpError("Invalid category", 400);
//       }
//       query.category = category.toLowerCase();
//     }

//     const saved = await VoidSavedInsight.find(query)
//       .sort({ created_at: -1 })
//       .lean();

//     const formatted = saved.map((item) => ({
//       _id: item._id,
//       category: item.category,
//       question: item.question,
//       insight: item.insight,
//       saved_date: item.saved_date,
//       created_at: item.created_at,
//     }));

//     return res.status(200).json({
//       success: true,
//       total: formatted.length,
//       data: formatted,
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

// const checkIfSaved = async (req, res) => {
//   try {
//     const userToken = tokenDecode(req.headers.authorization);
//     const userId = userToken.id;
//     const { id } = req.params;

//     if (!id) throw new HttpError("Insight ID is required", 400);

//     // Check by original_insight_id
//     const saved = await VoidSavedInsight.findOne({
//       user_id: userId,
//       original_insight_id: id,
//     });

//     return res.status(200).json({
//       success: true,
//       is_saved: !!saved,
//       saved_id: saved?._id || null,
//     });
//   } catch (error) {
//     if (error instanceof HttpError) {
//       return res.status(error.statusCode).json({ errorMessage: error.message });
//     }
//     return res.status(500).json({ serverError: error.message });
//   }
// };

module.exports = {
  // getCategories,
  // getCategoryQuestions,
  // getPersonalizedQuestions,
  // getAllPersonalizedQuestions,
  askQuestion,
  // getQuickInsight,
  getInsightHistory,
  // getTodayInsights,
  // saveInsight,
  // unsaveInsight,
  // getSavedInsights,
  // checkIfSaved,
};
