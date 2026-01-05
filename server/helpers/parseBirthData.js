const getTimezoneOffset = require("../helpers/getTimezoneOffset");

function parseBirthData(person) {
  if (!person?.birthDay || !person?.birthTime) {
    throw new Error("Invalid birth data");
  }

  const [year, month, day] = person.birthDay.split("-").map(Number);
  const [hour, minute] = person.birthTime.split(":").map(Number);

  return {
    year,
    month,
    day,
    hour,
    minute,
    lat: person.lat,
    lon: person.lon,
    tz: getTimezoneOffset(person.timezone),
  };
}

module.exports = parseBirthData;
