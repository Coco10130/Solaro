const getTimezoneOffset = require("./getTimezoneOffsetHelper");

function parseBirthData(person) {
  if (!person?.birthDay) {
    throw new Error("Birth date is required");
  }

  const [year, month, day] = person.birthDay.split("-").map(Number);

  let hour = 12;
  let minute = 0;

  if (person.birthTime) {
    const timeParts = person.birthTime.split(":").map(Number);
    hour = timeParts[0];
    minute = timeParts[1] || 0;
  }

  return {
    year,
    month,
    day,
    hour,
    minute,
    lat: person.lat,
    lon: person.lon,
    tz: getTimezoneOffset(person.timezone),
    hasBirthTime: !!person.birthTime,
  };
}

module.exports = parseBirthData;
