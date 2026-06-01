const decimalToDms = require("./decimalToDmsHelper");

const formatAscendantAndHouses = (natalChartData) => {
  const { big_three, houses } = natalChartData;

  const ascendant = {
    sign: big_three.ascendant.sign,
    ascendantDegree: decimalToDms(big_three.ascendant.deg_in_sign),
    label: "1st House Cusp",
  };

  const houseList = Object.entries(houses)
    .filter(([num]) => Number(num) !== 1)
    .map(([num, data]) => ({
      number: Number(num),
      roman: data.roman,
      sign: data.sign,
      ascendantDegree: decimalToDms(data.cusp_lon % 30),
    }));

  return { ascendant, houses: houseList };
};

module.exports = formatAscendantAndHouses;
