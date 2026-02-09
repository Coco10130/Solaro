import 'package:flutter_application/features/forecast/domain/entity/compatibility_insights_entity.dart';

class CompatibilityInsightsModel extends CompatibilityInsightsEntity {
  const CompatibilityInsightsModel({
    required super.bestMatch,
    required super.avoid,
    required super.totalMatches,
  });

  factory CompatibilityInsightsModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityInsightsModel(
      bestMatch: CompatibilityInsightsDataModel.fromJson(json['best_match']),
      avoid: CompatibilityInsightsDataModel.fromJson(json['avoid']),
      totalMatches: json['total_matches'],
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
      lifePathNumber: json['life_path_number'],
      description: json['description'],
    );
  }
}
