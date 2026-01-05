import 'package:flutter/material.dart';

class CurrentHourDataEntity {
  final bool isCurrent;
  final String time;
  final int elapsedMinutes;
  final int remainingMinutes;
  final double progressPercent;
  final bool isDay;
  final Color color1;
  final Color color2;

  CurrentHourDataEntity({
    required this.isCurrent,
    required this.time,
    required this.elapsedMinutes,
    required this.remainingMinutes,
    required this.progressPercent,
    required this.isDay,
    required this.color1,
    required this.color2,
  });
}
