/**
 * Static data for planetary hours - Ruling themes, Best activities, and Things to avoid
 */

const planetaryHoursData = {
  Sun: {
    ruling: {
      title: "Success, Authority & Vitality",
      description:
        "The Sun represents power, leadership, and life force. Solar hours are the most auspicious for activities requiring confidence, visibility, and personal power. This is the time when your personal power shines brightest.",
    },
    bestFor: [
      "Job interviews and presentations",
      "Launching initiatives and taking charge",
      "Public speaking and appearances",
      "Meeting authority figures",
      "Health and vitality rituals",
      "Starting new businesses",
      "Seeking recognition and advancement",
      "Working with authority figures",
      "Leadership activities",
      "Personal branding",
    ],
    avoid: [
      "Activities requiring secrecy or discretion",
      "Submissive negotiations",
      "Behind-the-scenes work",
      "Low-profile activities",
      "Overly aggressive approaches",
    ],
  },

  Moon: {
    ruling: {
      title: "Intuition, Emotions & Nurturing",
      description:
        "The Moon governs emotions, intuition, and the subconscious mind. Lunar hours enhance sensitivity, psychic awareness, and matters related to home and family.",
    },
    bestFor: [
      "Meditation and dream work",
      "Family gatherings and bonding",
      "Home improvement projects",
      "Nurturing relationships",
      "Intuitive decision making",
      "Creative visualization",
      "Emotional healing",
      "Cooking and domestic activities",
      "Working with women",
      "Short trips and travel",
    ],
    avoid: [
      "Major business decisions",
      "Confrontational situations",
      "Starting long-term projects",
      "Activities requiring strict logic",
      "Public speaking",
    ],
  },

  Mars: {
    ruling: {
      title: "Action, Courage & Competition",
      description:
        "Mars embodies energy, aggression, and assertiveness. Mars hours are ideal for activities requiring strength, courage, and competitive spirit.",
    },
    bestFor: [
      "Physical exercise and sports",
      "Competitive activities",
      "Surgery and medical procedures",
      "Mechanical work and repairs",
      "Standing up for yourself",
      "Military and defense matters",
      "Breaking bad habits",
      "Cutting ties with negative situations",
      "Athletic competitions",
      "Assertive negotiations",
    ],
    avoid: [
      "Peaceful negotiations",
      "Romantic dates",
      "Signing contracts",
      "Starting partnerships",
      "Activities requiring patience",
    ],
  },

  Mercury: {
    ruling: {
      title: "Communication, Learning & Commerce",
      description:
        "Mercury rules communication, intellect, and commerce. Mercury hours are excellent for mental activities, writing, and business transactions.",
    },
    bestFor: [
      "Writing and documentation",
      "Studying and learning",
      "Business negotiations",
      "Signing contracts",
      "Making phone calls",
      "Sending important emails",
      "Short trips",
      "Buying and selling",
      "Teaching and training",
      "Technology and computer work",
    ],
    avoid: [
      "Long-term commitments",
      "Emotional conversations",
      "Physical labor",
      "Spiritual practices",
      "Rest and relaxation",
    ],
  },

  Jupiter: {
    ruling: {
      title: "Expansion, Luck & Prosperity",
      description:
        "Jupiter represents growth, abundance, and good fortune. Jupiter hours are the most auspicious for activities involving expansion, wealth, and higher learning.",
    },
    bestFor: [
      "Financial investments",
      "Legal matters and court cases",
      "Higher education and philosophy",
      "Religious and spiritual practices",
      "Long-distance travel",
      "Publishing and broadcasting",
      "Charitable activities",
      "Asking for favors",
      "Job applications",
      "Expanding business",
    ],
    avoid: [
      "Cutting back or downsizing",
      "Restrictive activities",
      "Penny-pinching decisions",
      "Pessimistic planning",
      "Isolation activities",
    ],
  },

  Venus: {
    ruling: {
      title: "Love, Beauty & Harmony",
      description:
        "Venus governs love, beauty, and artistic expression. Venus hours are perfect for romantic endeavors, artistic pursuits, and creating harmony.",
    },
    bestFor: [
      "Romantic dates and proposals",
      "Artistic and creative work",
      "Beauty treatments and self-care",
      "Shopping for luxury items",
      "Decorating and design",
      "Social gatherings and parties",
      "Making peace and reconciliation",
      "Music and entertainment",
      "Fashion and styling",
      "Forming partnerships",
    ],
    avoid: [
      "Aggressive negotiations",
      "Competitive activities",
      "Surgery and medical procedures",
      "Breaking off relationships",
      "Harsh confrontations",
    ],
  },

  Saturn: {
    ruling: {
      title: "Discipline, Structure & Boundaries",
      description:
        "Saturn represents discipline, responsibility, and long-term planning. Saturn hours favor serious undertakings, establishing boundaries, and building lasting foundations.",
    },
    bestFor: [
      "Long-term planning",
      "Setting boundaries",
      "Real estate transactions",
      "Dealing with authority",
      "Organizing and structuring",
      "Ending bad habits",
      "Karmic work and lessons",
      "Building foundations",
      "Serious commitments",
      "Dealing with elderly matters",
    ],
    avoid: [
      "Starting new ventures",
      "Asking for favors",
      "Romantic pursuits",
      "Gambling and speculation",
      "Spontaneous activities",
    ],
  },
};

module.exports = planetaryHoursData;