const IMPORTANT_ASPECTS = new Set([
  "conjunction",
  "square",
  "trine",
  "opposition",
]);

const MAX_ASPECTS = 4;

function normalizeDailyAstro(astroData) {
  if (!astroData) return null;

  const planets = {};
  for (const [name, data] of Object.entries(astroData.planets || {})) {
    planets[name] = { sign: data.sign };
  }

  const aspects = (astroData.aspects || [])
    .filter((a) => IMPORTANT_ASPECTS.has(a.aspect))
    .sort((a, b) => a.orb - b.orb)
    .slice(0, MAX_ASPECTS)
    .map((a) => ({
      aspect: a.aspect,
      between: a.between,
    }));

  return {
    date: astroData.meta?.date,
    sun_sign: astroData.sun?.sign,
    moon_sign: astroData.moon?.sign,
    moon_phase: astroData.moon_phase,
    planets,
    aspects,
  };
}

module.exports = normalizeDailyAstro;
