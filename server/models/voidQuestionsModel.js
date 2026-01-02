const mongoose = require("mongoose");

const VoidQuestionsSchema = new mongoose.Schema(
  {
    user_id: {
      type: mongoose.Schema.Types.ObjectId,
      ref: "User",
      required: true,
      alias: "userId",
    },

    local_date: {
      type: String,
      required: true,
      alias: "localDate",
    },

    questions: {
      love: {
        type: [String],
        default: [],
      },
      social: {
        type: [String],
        default: [],
      },
      work: {
        type: [String],
        default: [],
      },
      self: {
        type: [String],
        default: [],
      },
       // Auto-delete field
      expires_at: {
        type: Date,
        default: () => new Date(Date.now() + 2 * 24 * 60 * 60 * 1000), // 2 days from now
      },
    },
  },
  {
    timestamps: {
      createdAt: "created_at",
      updatedAt: "updated_at",
    },
  }
);

// Index for efficient daily lookups
VoidQuestionsSchema.index({ user_id: 1, local_date: 1 }, { unique: true });

// TTL Index: MongoDB automatically deletes documents when expires_at is reached
VoidQuestionsSchema.index({ expires_at: 1 }, { expireAfterSeconds: 0 });

const VoidQuestions = mongoose.model("VoidQuestions", VoidQuestionsSchema);
module.exports = VoidQuestions;
