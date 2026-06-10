import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/key_insights_entity.dart';

class CompatibilityDataEntity extends Equatable {
  final SummaryEntity summary;
  final KeyInsightsEntity keyInsights;
  final CosmicTipEntity cosmicTip;

  const CompatibilityDataEntity({
    required this.summary,
    required this.keyInsights,
    required this.cosmicTip,
  });

  @override
  List<Object?> get props => [
    summary,
    keyInsights,
    cosmicTip,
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

class CosmicTipEntity extends Equatable {
  final String text;

  const CosmicTipEntity({required this.text});

  @override
  List<Object?> get props => [text];
}
