function getPlanetChakra(planet) {
  const chakraMap = {
    Sun: "Solar Plexus",
    Moon: "Sacral",
    Mercury: "Throat",
    Venus: "Heart",
    Mars: "Root",
    Jupiter: "Crown",
    Saturn: "Root",
  };
  return chakraMap[planet] || "Third Eye";
}

function getPlanetCrystal(planet) {
  const crystalMap = {
    Sun: "Citrine",
    Moon: "Moonstone",
    Mercury: "Blue Lace Agate",
    Venus: "Rose Quartz",
    Mars: "Red Jasper",
    Jupiter: "Amethyst",
    Saturn: "Black Tourmaline",
  };
  return crystalMap[planet] || "Clear Quartz";
}

function getPlanetMantra(planet) {
  const mantraMap = {
    Sun: "Om Suryaya Namaha",
    Moon: "Om Chandraya Namaha",
    Mercury: "Om Budhaya Namaha",
    Venus: "Om Shukraya Namaha",
    Mars: "Om Mangalaya Namaha",
    Jupiter: "Om Brihaspataye Namaha",
    Saturn: "Om Shanaishcharaya Namaha",
  };
  return mantraMap[planet] || "Om";
}

module.exports = {
  getPlanetChakra,
  getPlanetCrystal,
  getPlanetMantra,
};
