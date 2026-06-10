import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_entity.dart';

class AskTheStarsModel extends AskTheStarsEntity {
  const AskTheStarsModel({required super.message, required super.timezone});

  factory AskTheStarsModel.fromEntity(AskTheStarsEntity entity) {
    return AskTheStarsModel(message: entity.message, timezone: entity.timezone);
  }
}
