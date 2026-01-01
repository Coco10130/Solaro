import 'package:flutter_application/features/home/domain/entity/daily_cosmic_insight_entity.dart';

class DailyCosmicInsightModel extends DailyCosmicInsightEntity {
  const DailyCosmicInsightModel({required super.message, required super.tags});

  factory DailyCosmicInsightModel.fromJson(Map<String, dynamic> json) {
    return DailyCosmicInsightModel(
      message: json['message'],
      tags: List<String>.from(json['tags']),
    );
  }
}
