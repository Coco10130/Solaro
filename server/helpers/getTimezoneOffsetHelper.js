const { DateTime } = require("luxon");

function getTimezoneOffset(timezone) {
  if (!timezone) return 0;

  const dateTime = DateTime.now().setZone(timezone);

  if (!dateTime.isValid) {
    return 0;
  }

  return dateTime.offset / 60;
}

module.exports = getTimezoneOffset;
