const deriveChallengeSignals = (astroData) => {
  const planets = astroData.planets;

  // Count elements
  const elements = { fire: 0, earth: 0, air: 0, water: 0 };
  const qualities = { cardinal: 0, fixed: 0, mutable: 0 };

  Object.values(planets).forEach((planet) => {
    const element = planet.element?.toLowerCase();
    const quality = planet.quality?.toLowerCase();

    if (element && elements.hasOwnProperty(element)) {
      elements[element]++;
    }
    if (quality && qualities.hasOwnProperty(quality)) {
      qualities[quality]++;
    }
  });

  // Get dominants
  const sortedElements = Object.entries(elements).sort((a, b) => b[1] - a[1]);
  const sortedQualities = Object.entries(qualities).sort((a, b) => b[1] - a[1]);

  // Map aspect types to human labels
  const tensionLabelMap = {
    square: "internal friction",
    opposition: "push-pull dynamic",
    quincunx: "subtle misalignment",
  };

  // Filter challenging aspects only
  const challengingAspects = (astroData.aspects || []).filter((a) =>
    ["square", "opposition", "quincunx"].includes(a.aspect),
  );

  // Map to abstract tension types
  const tension_types = challengingAspects.map((a) => ({
    label: tensionLabelMap[a.aspect],
    intensity: a.orb <= 2 ? "strong" : a.orb <= 4 ? "moderate" : "mild",
  }));

  return {
    dominant_element: {
      name: sortedElements[0][0],
      count: sortedElements[0][1],
    },
    dominant_quality: {
      name: sortedQualities[0][0],
      count: sortedQualities[0][1],
    },
    tension_count: challengingAspects.length,
    tension_types,
    moon_phase: astroData.moon_phase || "Unknown",
  };
};

module.exports = deriveChallengeSignals;
