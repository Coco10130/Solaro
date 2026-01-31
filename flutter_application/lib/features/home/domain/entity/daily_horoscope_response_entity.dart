import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/day_at_a_glance_entity.dart';
import 'package:flutter_application/features/home/domain/entity/todays_focus_entity.dart';

class DailyHoroscopeResponseEntity extends Equatable {
  final TodaysFocusEntity todaysFocus;
  final DayAtAGlanceEntity dayAtAGlance;
  final String date;


  const DailyHoroscopeResponseEntity({
    required this.todaysFocus,
    required this.dayAtAGlance,
    required this.date,
  });

  @override
  List<Object?> get props => [todaysFocus, dayAtAGlance, date];
}
