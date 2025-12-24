import 'package:flutter_application/core/utils/color_util.dart';

import '../../../domain/entities/planetaryEntities/current_hour_data_entity.dart';

class CurrentHourDataModel {
  final bool isCurrent;
  final String time;
  final int elapsedMinutes;
  final int remainingMinutes;
  final double progressPercent;
  final bool isDay;
  final String color1;
  final String color2;

  CurrentHourDataModel({
    required this.isCurrent,
    required this.time,
    required this.elapsedMinutes,
    required this.remainingMinutes,
    required this.progressPercent,
    required this.isDay,
    required this.color1,
    required this.color2,
  });

  factory CurrentHourDataModel.fromJson(Map<String, dynamic> json) {
    return CurrentHourDataModel(
      isCurrent: json['is_current'],
      time: json['time'],
      elapsedMinutes: json['elapsed_minutes'],
      remainingMinutes: json['remaining_minutes'],
      progressPercent: (json['progress_percent'] as num).toDouble(),
      isDay: json['is_day'],
      color1: json['color1'],
      color2: json['color2'],
    );
  }

  CurrentHourDataEntity toEntity() {
    return CurrentHourDataEntity(
      isCurrent: isCurrent,
      time: time,
      elapsedMinutes: elapsedMinutes,
      remainingMinutes: remainingMinutes,
      progressPercent: progressPercent,
      isDay: isDay,
      color1: ColorUtil.hexToColor(color1),
      color2: ColorUtil.hexToColor(color2),
    );
  }
}
