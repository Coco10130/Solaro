import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';

class DailyGuidanceModel {
  final List<String> dos;
  final List<String> donts;

  DailyGuidanceModel({required this.dos, required this.donts});

  factory DailyGuidanceModel.fromJson(Map<String, dynamic> json) {
    return DailyGuidanceModel(
      dos: List<String>.from(json['dos']),
      donts: List<String>.from(json['donts']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'dos': dos, 'donts': donts};
  }

  DailyGuidanceEntity toEntity() {
    return DailyGuidanceEntity(dos: dos, donts: donts);
  }
}
