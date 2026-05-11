const getLifePathNumber = (zodiacSign) => {
  const zodiacToLifePath = {
    Aries: 1,
    Taurus: 2,
    Gemini: 3,
    Cancer: 4,
    Leo: 5,
    Virgo: 6,
    Libra: 7,
    Scorpio: 8,
    Sagittarius: 9,
    Capricorn: 1,
    Aquarius: 2,
    Pisces: 3,
  };

  return zodiacToLifePath[zodiacSign] || null;
};

const parseZodiacPairing = (zodiacPairing) => {
  const signs = zodiacPairing.split(" x ").map((s) => s.trim());
  return signs.map((sign) => getLifePathNumber(sign)).filter(Boolean);
};

const findBestMatch = (matches) => {
  if (!matches.length) return null;

  const sortedMatches = [...matches].sort(
    (a, b) =>
      b.compatibility_data.summary.total_score -
      a.compatibility_data.summary.total_score,
  );

  const bestMatch = sortedMatches[0];
  const numbers = parseZodiacPairing(
    bestMatch.compatibility_data.summary.zodiac_pairing,
  );

  return {
    numbers: numbers.join(" & "),
    description: bestMatch.compatibility_data.summary.match_label,
  };
};

const findWorstMatch = (matches) => {
  if (!matches.length) return null;

  const sortedMatches = [...matches].sort(
    (a, b) =>
      a.compatibility_data.summary.total_score -
      b.compatibility_data.summary.total_score,
  );

  const worstMatch = sortedMatches[0];
  const numbers = parseZodiacPairing(
    worstMatch.compatibility_data.summary.zodiac_pairing,
  );

  return {
    number: (numbers[1] || numbers[0]).toString(),
    description: getAvoidDescription(
      worstMatch.compatibility_data.summary.total_score,
    ),
  };
};

const getAvoidDescription = (score) => {
  if (score < 40) return "Highly Incompatible";
  if (score < 55) return "Too Rigid";
  if (score < 65) return "Challenging Dynamic";
  return "Needs Extra Work";
};

module.exports = {
  findBestMatch,
  findWorstMatch,
};
