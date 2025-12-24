import 'package:flutter/services.dart';

class PlanetaryHoursEntity {
  final Color color1;
  final Color color2;
  final double percentage;
  final String planet;
  final bool isCurrent;
  final String time;

  PlanetaryHoursEntity({
    required this.color1,
    required this.color2,
    required this.percentage,
    required this.isCurrent,
    required this.planet,
    required this.time,
  });

  factory PlanetaryHoursEntity.fallback() {
    return PlanetaryHoursEntity(
      planet: 'Loading',
      isCurrent: false,
      time: '--:--',
      percentage: 0.0,
      color1: const Color(0xFFE5E7EB),
      color2: const Color(0xFF9CA3AF),
    );
  }
}
