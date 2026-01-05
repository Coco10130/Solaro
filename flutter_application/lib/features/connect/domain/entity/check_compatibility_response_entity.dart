class CheckCompatibilityResponseEntity {
  final SummaryEntity summary;
  final ScoresEntity scores;
  final KeyHighlightsEntity keyHighlights;
  final String cosmicTip;
  final String cachedResultId;

  CheckCompatibilityResponseEntity({
    required this.summary,
    required this.scores,
    required this.keyHighlights,
    required this.cosmicTip,
    required this.cachedResultId,
  });
}

class SummaryEntity {
  final String zodiacPairing;
  final int totalScore;
  final String tagline;
  final String matchLabel;

  const SummaryEntity({
    required this.zodiacPairing,
    required this.totalScore,
    required this.tagline,
    required this.matchLabel,
  });
}

class ScoreDetailEntity {
  final int value;
  final String description;

  const ScoreDetailEntity({required this.value, required this.description});
}

class ScoresEntity {
  final ScoreDetailEntity loveEmotional;
  final ScoreDetailEntity communication;
  final ScoreDetailEntity chemistry;
  final ScoreDetailEntity longTerm;

  const ScoresEntity({
    required this.loveEmotional,
    required this.communication,
    required this.chemistry,
    required this.longTerm,
  });
}

class KeyHighlightsEntity {
  final List<String> strengths;
  final List<String> challenges;

  const KeyHighlightsEntity({
    required this.strengths,
    required this.challenges,
  });
}
