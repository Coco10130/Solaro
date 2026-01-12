import 'package:equatable/equatable.dart';

class CheckCompatibilityResponseEntity extends Equatable {
  final CompatibilityDataEntity compatibilityData;
  final PersonDataEntity personA;
  final PersonDataEntity personB;
  final String cachedResultId;

  const CheckCompatibilityResponseEntity({
    required this.compatibilityData,
    required this.personA,
    required this.personB,
    required this.cachedResultId,
  });

  @override
  List<Object?> get props => [
    compatibilityData,
    personA,
    personB,
    cachedResultId,
  ];
}

class CompatibilityDataEntity extends Equatable {
  final SummaryEntity summary;
  final ScoresEntity scores;
  final KeyHighlightsEntity keyHighlights;
  final String cosmicTip;

  const CompatibilityDataEntity({
    required this.summary,
    required this.scores,
    required this.keyHighlights,
    required this.cosmicTip,
  });

  @override
  List<Object?> get props => [summary, scores, keyHighlights, cosmicTip];
}

class PersonDataEntity extends Equatable {
  final String? name;
  final String? image;

  const PersonDataEntity({required this.image, required this.name});

  @override
  List<Object?> get props => [name, image];
}

class SummaryEntity extends Equatable {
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

  @override
  List<Object?> get props => [zodiacPairing, totalScore, tagline, matchLabel];
}

class ScoreDetailEntity extends Equatable {
  final int value;
  final String description;

  const ScoreDetailEntity({required this.value, required this.description});

  @override
  List<Object?> get props => [value, description];
}

class ScoresEntity extends Equatable {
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

  @override
  List<Object?> get props => [
    loveEmotional,
    communication,
    chemistry,
    longTerm,
  ];
}

class KeyHighlightsEntity extends Equatable {
  final List<String> strengths;
  final List<String> challenges;

  const KeyHighlightsEntity({
    required this.strengths,
    required this.challenges,
  });

  @override
  List<Object?> get props => [strengths, challenges];
}
