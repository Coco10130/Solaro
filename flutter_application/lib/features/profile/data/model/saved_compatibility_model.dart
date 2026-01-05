import 'package:flutter_application/features/connect/data/model/check_compatibility_response_model.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';

class SavedCompatibilityModel extends SavedCompatibilityEntity {
  const SavedCompatibilityModel({
    required super.summary,
    required super.scores,
    required super.keyHighlights,
    required super.cosmicTip,
    required super.createdAt,
  });

  factory SavedCompatibilityModel.fromJson(Map<String, dynamic> json) {
    return SavedCompatibilityModel(
      summary: SummaryModel.fromJson(json['summary']),
      scores: ScoresModel.fromJson(json['scores']),
      keyHighlights: KeyHighlightsModel.fromJson(json['key_highlights']),
      cosmicTip: json['cosmic_tip'],
      createdAt: json['created_at'],
    );
  }
}
