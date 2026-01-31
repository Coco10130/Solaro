import 'package:flutter_application/features/home/domain/entity/daily_affirmation_entity.dart';

class DailyAffirmationModel extends DailyAffirmationEntity {
  const DailyAffirmationModel({required super.affirmation});

  factory DailyAffirmationModel.fromJson(Map<String, dynamic> json) {
    return DailyAffirmationModel(affirmation: json['affirmation']);
  }
}
