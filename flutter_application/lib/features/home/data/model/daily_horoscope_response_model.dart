import 'package:flutter_application/features/home/data/model/day_at_a_glance_model.dart';
import 'package:flutter_application/features/home/data/model/todays_focus_model.dart';
import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';

class DailyHoroscopeResponseModel extends DailyHoroscopeResponseEntity {
  const DailyHoroscopeResponseModel({
    required super.todaysFocus,
    required super.dayAtAGlance,
    required super.date,
  });

  factory DailyHoroscopeResponseModel.fromJson(Map<String, dynamic> json) {
    return DailyHoroscopeResponseModel(
      todaysFocus: TodaysFocusModel.fromJson(json['today_focus']),
      dayAtAGlance: DayAtAGlanceModel.fromJson(json['day_at_glance']),
      date: json['date'] ?? "No Date",
    );
  }
}
