import 'package:equatable/equatable.dart';

class CompatibilityDataEntity extends Equatable {
  final SummaryEntity summary;
  final KeyInsightsEntity keyInsights;
  final CosmicTipsEntity cosmicTips;

  const CompatibilityDataEntity({
    required this.summary,
    required this.keyInsights,
    required this.cosmicTips,
  });

  @override
  List<Object?> get props => [summary, keyInsights, cosmicTips];
}

class SummaryEntity extends Equatable {
  final String relationshipType;
  final int totalScore;
  final String tagline;
  final String matchLabel;
  final String zodiacPairing;

  const SummaryEntity({
    required this.relationshipType,
    required this.totalScore,
    required this.tagline,
    required this.matchLabel,
    required this.zodiacPairing,
  });

  @override
  List<Object?> get props => [
    relationshipType,
    totalScore,
    tagline,
    matchLabel,
    zodiacPairing,
  ];
}

class KeyInsightsEntity extends Equatable {
  final KeyInsightsDataEntity strengths;
  final KeyInsightsDataEntity challenges;

  const KeyInsightsEntity({required this.strengths, required this.challenges});

  @override
  List<Object?> get props => [strengths, challenges];
}

class KeyInsightsDataEntity extends Equatable {
  final String title;
  final List<String> bullets;

  const KeyInsightsDataEntity({required this.title, required this.bullets});

  @override
  List<Object?> get props => [title, bullets];
}

class CosmicTipsEntity extends Equatable {
  final String text;

  const CosmicTipsEntity({required this.text});

  @override
  List<Object?> get props => [text];
}
