function getUserLocalDate(timezone) {
  const now = new Date();

  const local = new Date(now.toLocaleString("en-US", { timeZone: timezone }));

  return {
    year: local.getFullYear(),
    month: local.getMonth() + 1,
    day: local.getDate(),
  };
}

module.exports = getUserLocalDate;
