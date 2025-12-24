const TAG_MAPPING = {
  Mercury: ["Communication", "Clarity"],
  Venus: ["Love", "Harmony"],
  Mars: ["Passion", "Growth"],
  Moon: ["Intuition", "Reflection"],
  Sun: ["Creativity", "Growth"],
  Jupiter: ["Growth", "Connection"],
  Saturn: ["Reflection", "Clarity"],
};

module.exports = function buildSuggestedTags(cosmicSignals) {
  const dayRuler = cosmicSignals.day_ruler;
  const baseTags = TAG_MAPPING[dayRuler] || ["Intuition", "Connection"];

  const moonPhase = cosmicSignals.moon_phase?.toLowerCase() || "";

  if (moonPhase.includes("new")) {
    baseTags.push("Growth", "Creativity");
  } else if (moonPhase.includes("full")) {
    baseTags.push("Clarity", "Passion");
  } else if (moonPhase.includes("waning")) {
    baseTags.push("Reflection", "Harmony");
  } else if (moonPhase.includes("waxing")) {
    baseTags.push("Growth", "Connection");
  }

  return [...new Set(baseTags)];
};
