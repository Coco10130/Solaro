const decimalToDms = (degInSign) => {
  const degrees = Math.floor(degInSign);
  const minutesDecimal = (degInSign - degrees) * 60;
  const minutes = Math.floor(minutesDecimal);
  const seconds = Math.floor((minutesDecimal - minutes) * 60);

  return `${String(degrees).padStart(2, "0")}°`;
};
module.exports = decimalToDms;
