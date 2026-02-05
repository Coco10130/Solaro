import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/key_insights_entity.dart';
import 'package:flutter_application/features/match/domain/entity/scores_entity.dart';

class CompatibilityDataEntity extends Equatable {
  final SummaryEntity summary;
  final MainSectionEntity mainSection;
  final KeyInsightsEntity keyInsights;
  final TextDataEntity cosmicTip;
  final TextDataEntity unlockFullPotential;
  final ScoresEntity scores;

  const CompatibilityDataEntity({
    required this.summary,
    required this.mainSection,
    required this.keyInsights,
    required this.cosmicTip,
    required this.unlockFullPotential,
    required this.scores,
  });

  @override
  List<Object?> get props => [
    summary,
    mainSection,
    keyInsights,
    cosmicTip,
    unlockFullPotential,
    scores,
  ];
}

class SummaryEntity extends Equatable {
  final String relationshipType;
  final String zodiacPairing;
  final int totalScore;
  final String tagline;
  final String matchLabel;

  const SummaryEntity({
    required this.relationshipType,
    required this.zodiacPairing,
    required this.totalScore,
    required this.tagline,
    required this.matchLabel,
  });

  @override
  List<Object?> get props => [
    relationshipType,
    zodiacPairing,
    totalScore,
    tagline,
    matchLabel,
  ];
}

class MainSectionEntity extends Equatable {
  final String title;
  final String description;

  const MainSectionEntity({required this.title, required this.description});

  @override
  List<Object?> get props => [title, description];
}

class TextDataEntity extends Equatable {
  final String text;

  const TextDataEntity({required this.text});

  @override
  List<Object?> get props => [text];
}
