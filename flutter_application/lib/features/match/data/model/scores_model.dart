import 'package:flutter_application/features/match/domain/entity/scores_entity.dart';

class ScoresModel extends ScoresEntity {
  const ScoresModel({
    required super.chemistry,
    required super.communication,
    required super.longTerm,
    required super.loveEmotional,
    required super.total,
  });

  factory ScoresModel.fromJson(Map<String, dynamic> json) {
    return ScoresModel(
      chemistry: ScoresDataModel.fromJson(json['chemistry']),
      communication: ScoresDataModel.fromJson(json['communication']),
      longTerm: ScoresDataModel.fromJson(json['long_term']),
      loveEmotional: ScoresDataModel.fromJson(json['love_emotional']),
      total: ScoresDataModel.fromJson(json['total']),
    );
  }
}

class ScoresDataModel extends ScoresDataEntity {
  const ScoresDataModel({required super.value, required super.description});

  factory ScoresDataModel.fromJson(Map<String, dynamic> json) {
    return ScoresDataModel(
      value: json['value'] as int,
      description: json['description'] as String,
    );
  }
}
