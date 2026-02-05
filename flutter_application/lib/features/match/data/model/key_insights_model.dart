import 'package:flutter_application/features/match/domain/entity/key_insights_entity.dart';

class KeyInsightsModel extends KeyInsightsEntity {
  const KeyInsightsModel({required super.strengths, required super.challenges});

  factory KeyInsightsModel.fromJson(Map<String, dynamic> json) {
    return KeyInsightsModel(
      strengths: KeyInsightsDataModel.fromJson(json['strengths']),
      challenges: KeyInsightsDataModel.fromJson(json['challenges']),
    );
  }
}

class KeyInsightsDataModel extends KeyInsightsDataEntity {
  const KeyInsightsDataModel({required super.title, required super.bullets});

  factory KeyInsightsDataModel.fromJson(Map<String, dynamic> json) {
    return KeyInsightsDataModel(
      title: json['title'] as String,
      bullets: List<String>.from(json['bullets'] as List),
    );
  }
}
