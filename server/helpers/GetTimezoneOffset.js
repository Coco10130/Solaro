const { DateTime } = require("luxon");

function getTimezoneOffset(timezone) {
  if (!timezone) return 0;

  return DateTime.now().setZone(timezone).offset / 60;
}

module.exports = getTimezoneOffset;
