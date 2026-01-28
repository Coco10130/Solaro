function calculatePersonalDayNumber(dateNow, personalYearNumber) {
  const date = dateNow instanceof Date ? dateNow : new Date(dateNow);

  const day = date.getDate();
  const month = date.getMonth() + 1;

  let sum = personalYearNumber + month + day;

  while (sum > 9 && sum !== 11 && sum !== 22 && sum !== 33) {
    sum = sum
      .toString()
      .split("")
      .reduce((acc, digit) => acc + parseInt(digit), 0);
  }

  return sum;
}

module.exports = calculatePersonalDayNumber;
