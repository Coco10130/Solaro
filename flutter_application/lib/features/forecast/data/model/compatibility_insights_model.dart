import 'package:flutter_application/features/forecast/domain/entity/compatibility_insights_entity.dart';

class CompatibilityInsightsModel extends CompatibilityInsightsEntity {
  const CompatibilityInsightsModel({
    super.bestMatch,
    super.avoid,
    required super.totalMatches,
  });

  factory CompatibilityInsightsModel.fromJson(Map<String, dynamic> json) {
    CompatibilityInsightsDataModel? bestMatch;
    if (json['best_match'] != null) {
      bestMatch = CompatibilityInsightsDataModel.fromJson(
        json['best_match'] as Map<String, dynamic>,
      );
    }

    CompatibilityInsightsDataModel? avoid;
    if (json['avoid'] != null) {
      avoid = CompatibilityInsightsDataModel.fromJson(
        json['avoid'] as Map<String, dynamic>,
      );
    }

    return CompatibilityInsightsModel(
      bestMatch: bestMatch,
      avoid: avoid,
      totalMatches: json['total_matches'] as int? ?? 0,
    );
  }
}

class CompatibilityInsightsDataModel
    extends CompatibilityDataInsightsDataEntity {
  const CompatibilityInsightsDataModel({
    required super.lifePathNumber,
    required super.description,
  });

  factory CompatibilityInsightsDataModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityInsightsDataModel(
      lifePathNumber: json['life_path_number'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }
}
