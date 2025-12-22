const INTEREST_DOMAINS = {
  relationships: ["love", "family"],
  work_finance: ["career", "business", "money"],
  other: ["other"],
};

function groupInterests(interests) {
  const grouped = {};

  for (const [domain, domainInterests] of Object.entries(INTEREST_DOMAINS)) {
    const matches = interests.filter((i) =>
      domainInterests.includes(i.toLowerCase())
    );

    if (matches.length > 0) {
      grouped[domain] = matches;
    }
  }

  return grouped;
}

module.exports = groupInterests;
