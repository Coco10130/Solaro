import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

class SavedCompatibilityEntity extends Equatable {
  final SummaryEntity summary;
  final ScoresEntity scores;
  final KeyHighlightsEntity keyHighlights;
  final String cosmicTip;
  final String createdAt;

  const SavedCompatibilityEntity({
    required this.summary,
    required this.scores,
    required this.keyHighlights,
    required this.cosmicTip,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    summary,
    scores,
    keyHighlights,
    cosmicTip,
    createdAt,
  ];
}
