const IMPORTANT_ASPECTS = new Set([
  "conjunction",
  "square",
  "trine",
  "opposition",
  "sextile",
]);

const MAX_ASPECTS = 4;

function normalizeDailyAstro(astroData) {
  if (!astroData) return null;

  const aspects = (astroData.aspects || [])
    .filter((a) => IMPORTANT_ASPECTS.has(a.type))
    .sort((a, b) => a.orb - b.orb)
    .slice(0, MAX_ASPECTS)
    .map((a) => ({
      type: a.type,
      from: a.from,
      to: a.to,
    }));

  return {
    date: astroData.date,
    weekday: astroData.weekday,
    planetaryDay: astroData.planetary_day,
    moonPhase: astroData.moon_phase,
    aspects,
  };
}

module.exports = normalizeDailyAstro;
