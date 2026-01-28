function calculatePersonalYearNumber(birthDate, currentYear) {
  // Handle both Date objects and strings
  const date = birthDate instanceof Date ? birthDate : new Date(birthDate);

  const birthDay = date.getDate();
  const birthMonth = date.getMonth() + 1;

  const dayDigits = birthDay.toString().split("").map(Number);
  const monthDigits = birthMonth.toString().split("").map(Number);
  const yearDigits = currentYear.toString().split("").map(Number);
  const allDigits = [...dayDigits, ...monthDigits, ...yearDigits];

  let sum = allDigits.reduce((acc, digit) => acc + digit, 0);

  while (sum > 9 && sum !== 11 && sum !== 22 && sum !== 33) {
    sum = sum
      .toString()
      .split("")
      .reduce((acc, digit) => acc + parseInt(digit), 0);
  }

  return sum;
}

module.exports = calculatePersonalYearNumber;
