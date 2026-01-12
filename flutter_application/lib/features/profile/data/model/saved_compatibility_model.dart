import 'package:flutter_application/features/connect/data/model/check_compatibility_response_model.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';

class SavedCompatibilityModel extends SavedCompatibilityEntity {
  const SavedCompatibilityModel({
    required super.personA,
    required super.personB,
    required super.summary,
    required super.scores,
    required super.keyHighlights,
    required super.cosmicTip,
    required super.createdAt,
  });

  factory SavedCompatibilityModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    final Map<String, dynamic> safeData = data is Map<String, dynamic>
        ? data
        : {};

    final rawPersonA = safeData['personA'];
    final rawPersonB = safeData['personB'];

    return SavedCompatibilityModel(
      personA: rawPersonA is Map<String, dynamic>
          ? PersonDataModel.fromJson(rawPersonA)
          : null,

      personB: rawPersonB is Map<String, dynamic>
          ? PersonDataModel.fromJson(rawPersonB)
          : null,

      summary: SummaryModel.fromJson(json['summary'] ?? {}),
      scores: ScoresModel.fromJson(json['scores'] ?? {}),
      keyHighlights: KeyHighlightsModel.fromJson(json['key_highlights'] ?? {}),
      cosmicTip: json['cosmic_tip'],
      createdAt: json['created_at'],
    );
  }
}
