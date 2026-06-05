const ZODIAC_SIGNS = [
  { sign: "Capricorn", starts: [12, 22], ends: [1, 19] },
  { sign: "Aquarius", starts: [1, 20], ends: [2, 18] },
  { sign: "Pisces", starts: [2, 19], ends: [3, 20] },
  { sign: "Aries", starts: [3, 21], ends: [4, 19] },
  { sign: "Taurus", starts: [4, 20], ends: [5, 20] },
  { sign: "Gemini", starts: [5, 21], ends: [6, 20] },
  { sign: "Cancer", starts: [6, 21], ends: [7, 22] },
  { sign: "Leo", starts: [7, 23], ends: [8, 22] },
  { sign: "Virgo", starts: [8, 23], ends: [9, 22] },
  { sign: "Libra", starts: [9, 23], ends: [10, 22] },
  { sign: "Scorpio", starts: [10, 23], ends: [11, 21] },
  { sign: "Sagittarius", starts: [11, 22], ends: [12, 21] },
];

const isMonthDayInRange = (month, day, starts, ends) => {
  const [startMonth, startDay] = starts;
  const [endMonth, endDay] = ends;

  if (startMonth > endMonth) {
    return (
      (month === startMonth && day >= startDay) ||
      (month === endMonth && day <= endDay)
    );
  }

  return (
    (month === startMonth && day >= startDay) ||
    (month === endMonth && day <= endDay) ||
    (month > startMonth && month < endMonth)
  );
};

const normalizeZodiacSign = (sign) => {
  if (!sign || typeof sign !== "string") {
    return null;
  }

  const normalizedSign = sign.trim().toLowerCase();
  const matchedSign = ZODIAC_SIGNS.find(
    ({ sign: zodiacSign }) => zodiacSign.toLowerCase() === normalizedSign,
  );

  return matchedSign?.sign || null;
};

const getZodiacSignFromBirthDate = (birthDate) => {
  if (!birthDate || typeof birthDate !== "string") {
    return null;
  }

  const dateOnly = birthDate.split("T")[0];
  const [, month, day] = dateOnly.split("-").map(Number);

  if (!month || !day) {
    return null;
  }

  const matchedSign = ZODIAC_SIGNS.find(({ starts, ends }) =>
    isMonthDayInRange(month, day, starts, ends),
  );

  return matchedSign?.sign || null;
};

const buildZodiacPairing = (personASign, personBSign) => {
  if (!personASign || !personBSign) {
    return null;
  }

  return `${personASign} x ${personBSign}`;
};

module.exports = {
  buildZodiacPairing,
  getZodiacSignFromBirthDate,
  normalizeZodiacSign,
};
