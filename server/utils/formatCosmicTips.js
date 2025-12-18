const INTEREST_MAP = require("../constants/interestMap");

function formatCosmicTips(geminiResult) {
  return Object.entries(geminiResult)
    .map(([key, tip]) => {
      const meta = INTEREST_MAP[key];

      if (!meta) return null;

      return {
        key,
        title: meta.label,
        icon: meta.icon,
        tip,
      };
    })
    .filter(Boolean);
}

module.exports = formatCosmicTips;
