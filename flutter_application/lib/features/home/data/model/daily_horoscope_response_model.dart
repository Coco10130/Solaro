import 'package:flutter_application/features/home/domain/entity/daily_horoscope_response_entity.dart';

class DailyHoroscopeResponseModel extends DailyHoroscopeResponseEntity {
  const DailyHoroscopeResponseModel({
    required super.todaysFocus,
    required super.dayAtAGlance,
  });

  factory DailyHoroscopeResponseModel.fromJson(Map<String, dynamic> json) {
    return DailyHoroscopeResponseModel(
      todaysFocus: json['todays_focus'],
      dayAtAGlance: json['day_at_glance'],
    );
  }
}
