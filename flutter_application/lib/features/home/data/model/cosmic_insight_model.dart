import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';

class CosmicInsightModel {
  final String message;
  final List<String> tags;

  CosmicInsightModel({required this.message, required this.tags});

  factory CosmicInsightModel.fromJson(Map<String, dynamic> json) {
    return CosmicInsightModel(
      message: json['message'],
      tags: List<String>.from(json['tags']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'tags': tags};
  }

  CosmicInsightEntity toEntity() {
    return CosmicInsightEntity(message: message, tags: tags);
  }
}
