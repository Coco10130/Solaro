import 'package:flutter_application/features/home/domain/entity/day_at_a_glance_entity.dart';

class DayAtAGlanceModel extends DayAtAGlanceEntity {
  const DayAtAGlanceModel({
    required super.love,
    required super.work,
    required super.self,
  });

  factory DayAtAGlanceModel.fromJson(Map<String, dynamic> json) {
    return DayAtAGlanceModel(
      love: DayAtAGlanceItemModel.fromJson(json['love']),
      work: DayAtAGlanceItemModel.fromJson(json['work']),
      self: DayAtAGlanceItemModel.fromJson(json['self']),
    );
  }
}

class DayAtAGlanceItemModel extends DayAtAGlanceItemEntity {
  const DayAtAGlanceItemModel({
    required super.heading,
    required super.description,
  });

  factory DayAtAGlanceItemModel.fromJson(Map<String, dynamic> json) {
    return DayAtAGlanceItemModel(
      heading: json['heading'] ?? "No Heading",
      description: json['description'] ?? "No Description",
    );
  }
}
