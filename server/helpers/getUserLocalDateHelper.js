const { DateTime } = require("luxon");

function getUserLocalDate(timezone) {
  const dt = DateTime.now().setZone(timezone);

  if (!dt.isValid) {
    throw new Error("Invalid timezone");
  }

  return {
    year: dt.year,
    month: dt.month,
    day: dt.day,
    // isoDate: dt.toISODate(), // optional
  };
}

module.exports = getUserLocalDate;
