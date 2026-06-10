import 'package:flutter_application/features/home/data/model/day_at_a_glance_model.dart';
import 'package:flutter_application/features/home/data/model/todays_focus_model.dart';
import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';

class DailyHoroscopeResponseModel extends DailyHoroscopeResponseEntity {
  const DailyHoroscopeResponseModel({
    required super.todaysFocus,
    required super.dayAtAGlance,
  });

  factory DailyHoroscopeResponseModel.fromJson(Map<String, dynamic> json) {
    return DailyHoroscopeResponseModel(
      dayAtAGlance: DayAtAGlanceModel.fromJson(json['day_at_glance']),
      todaysFocus: TodaysFocusModel.fromJson(json['today_focus']),
    );
  }
}
