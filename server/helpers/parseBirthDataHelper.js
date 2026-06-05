const getTimezoneOffset = require("./getTimezoneOffsetHelper");

function parseBirthData(person) {
  if (!person?.birthDay) {
    throw new Error("Birth date is required");
  }

  const [year, month, day] = person.birthDay.split("-").map(Number);

  let hour = 12;
  let minute = 0;
  const hasBirthTime =
    typeof person.birthTime === "string" && person.birthTime.trim().length > 0;

  if (hasBirthTime) {
    const timeParts = person.birthTime.trim().split(":").map(Number);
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
    hasBirthTime,
    zodiacSign: person.zodiacSign || null,
  };
}

module.exports = parseBirthData;
