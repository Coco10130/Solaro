import 'package:flutter_application/features/home/domain/entity/daily_guidance_entity.dart';

class DailyGuidanceModel extends DailyGuidanceEntity {
  const DailyGuidanceModel({required super.dos, required super.donts});

  factory DailyGuidanceModel.fromJson(Map<String, dynamic> json) {
    return DailyGuidanceModel(
      dos: List<String>.from(json['dos']),
      donts: List<String>.from(json['donts']),
    );
  }
}
