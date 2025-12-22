const GROUP_META = {
  relationships: {
    title: "Love & Relationships",
    icon: "heart",
  },
  work_finance: {
    title: "Career & Finance",
    icon: "briefcase",
  },
  other: {
    title: "General",
    icon: "sparkles",
  },
};

function formatCosmicTips(geminiResponse) {
  if (!geminiResponse || typeof geminiResponse !== "object") {
    return [];
  }

  return Object.entries(geminiResponse)
    .map(([groupKey, tip]) => {
      const meta = GROUP_META[groupKey];
      if (!meta) return null;

      return {
        key: groupKey,
        title: meta.title,
        icon: meta.icon,
        tip,
      };
    })
    .filter(Boolean);
}

module.exports = formatCosmicTips;
