import 'package:flutter_application/features/home/domain/entity/todays_focus_entity.dart';

class TodaysFocusModel extends TodaysFocusEntity {
  const TodaysFocusModel({
    required super.heading,
    required super.horoscope,
    required super.tags,
  });

  factory TodaysFocusModel.fromJson(Map<String, dynamic> json) {
    return TodaysFocusModel(
      heading: json['heading'] ?? "No Heading",
      horoscope: json['horoscope'] ?? "No Horoscope",
      tags: List<String>.from(json['tags']),
    );
  }
}
