// utils/deriveChallengeSignals.js

const clamp = (n, min, max) => Math.max(min, Math.min(max, n));

const calculateFocusLevel = ({
  dominant_quality,
  tension_count,
  tension_types,
}) => {
  let score = 78;

  // Quality influence
  if (dominant_quality.name === "mutable") score -= 10;
  if (dominant_quality.name === "cardinal") score += 4;
  if (dominant_quality.name === "fixed") score += 7;

  // Tension influence
  score -= tension_count * 6;

  // Aspect intensity influence
  tension_types.forEach((t) => {
    if (t.intensity === "strong") score -= 6;
    if (t.intensity === "moderate") score -= 3;
    if (t.intensity === "mild") score -= 1;
  });

  return clamp(Math.round(score), 30, 95);
};

const deriveChallengeSignals = (astroData) => {
  const planets = astroData.planets || {};

  // --- Count elements & qualities ---
  const elements = { fire: 0, earth: 0, air: 0, water: 0 };
  const qualities = { cardinal: 0, fixed: 0, mutable: 0 };

  Object.values(planets).forEach((planet) => {
    const element = planet.element?.toLowerCase();
    const quality = planet.quality?.toLowerCase();

    if (element && elements[element] !== undefined) {
      elements[element]++;
    }

    if (quality && qualities[quality] !== undefined) {
      qualities[quality]++;
    }
  });

  // --- Sort dominants ---
  const sortedElements = Object.entries(elements).sort((a, b) => b[1] - a[1]);
  const sortedQualities = Object.entries(qualities).sort((a, b) => b[1] - a[1]);

  // --- Map aspect types ---
  const tensionLabelMap = {
    square: "internal friction",
    opposition: "push-pull dynamic",
    quincunx: "subtle misalignment",
  };

  // --- Filter challenging aspects ---
  const challengingAspects = (astroData.aspects || []).filter((a) =>
    ["square", "opposition", "quincunx"].includes(a.aspect),
  );

  // --- Normalize tensions ---
  const tension_types = challengingAspects.map((a) => ({
    label: tensionLabelMap[a.aspect] || a.aspect,
    intensity: a.orb <= 2 ? "strong" : a.orb <= 4 ? "moderate" : "mild",
    orb: a.orb,
    between: a.between,
  }));

  // --- Calculate focus ---
  const focus_level = calculateFocusLevel({
    dominant_quality: {
      name: sortedQualities[0][0],
      count: sortedQualities[0][1],
    },
    tension_count: challengingAspects.length,
    tension_types,
  });

  return {
    dominant_element: {
      name: sortedElements[0][0],
      count: sortedElements[0][1],
      breakdown: elements,
    },

    dominant_quality: {
      name: sortedQualities[0][0],
      count: sortedQualities[0][1],
      breakdown: qualities,
    },

    tension_count: challengingAspects.length,

    tension_types,

    moon_phase: astroData.moon_phase || "Unknown",

    focus_level,
  };
};

module.exports = deriveChallengeSignals;
