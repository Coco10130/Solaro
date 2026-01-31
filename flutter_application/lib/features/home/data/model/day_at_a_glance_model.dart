import 'package:flutter_application/features/home/domain/entity/day_at_a_glance_entity.dart';

class DayAtAGlanceModel extends DayAtAGlanceEntity {
  const DayAtAGlanceModel({
    required super.love,
    required super.work,
    required super.self,
  });

  factory DayAtAGlanceModel.fromJson(Map<String, dynamic> json) {
    return DayAtAGlanceModel(
      love: json['love'] ?? "No Data",
      work: json['work'] ?? "No Data",
      self: json['self'] ?? "No Data",
    );
  }
}
