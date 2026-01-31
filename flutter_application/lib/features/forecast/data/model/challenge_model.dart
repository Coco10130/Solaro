import 'package:flutter_application/features/forecast/domain/entity/challenge_entity.dart';

class ChallengeModel extends ChallengeEntity {
  const ChallengeModel({
    required super.title,
    required super.severity,
    required super.description,
    required super.advice,
    required super.focusLevel,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      title: json['title'] as String,
      severity: json['severity'] as String,
      description: json['description'] as String,
      advice: json['advice'] as String,
      focusLevel: json['focus_level'] as int,
    );
  }
}
