function normalizeLocation(input) {
  return input.toLowerCase().replace(/\s+/g, " ").trim();
}

module.exports = normalizeLocation;
