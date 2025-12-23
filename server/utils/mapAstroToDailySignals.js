function mapAstroToDailySignals(normalizedAstro) {
  if (!normalizedAstro) return null;

  const signals = {
    dayTheme: "steady growth and opportunity",
    emotionalTone: "balanced but easily overstretched",
    communicationTheme: "supportive with a need for clarity",
    cautionTheme: "avoid overpromising or rushing commitments",
    momentum: "progress improves through refinement",
  };

  // Aspect-based tuning (light, deterministic, safe)
  for (const aspect of normalizedAstro.aspects || []) {
    if (aspect.type === "square") {
      signals.cautionTheme = "avoid pushing beyond realistic limits";
    }

    if (aspect.type === "trine") {
      signals.dayTheme = "natural flow and cooperation";
    }

    if (aspect.type === "opposition") {
      signals.emotionalTone = "mixed signals require balance";
    }

    if (aspect.type === "conjunction") {
      signals.communicationTheme =
        "focus and intensity around key conversations";
    }
  }

  return {
    date: normalizedAstro.date,
    signals,
  };
}

module.exports = mapAstroToDailySignals;
