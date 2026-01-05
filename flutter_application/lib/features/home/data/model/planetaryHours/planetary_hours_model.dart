import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'package:flutter_application/core/utils/color_util.dart';

class PlanetaryHoursModel {
  final String color1;
  final String color2;
  final double percentage;
  final String planet;
  final bool is_current;
  final String time;

  PlanetaryHoursModel({
    required this.color1,
    required this.color2,
    required this.percentage,
    required this.is_current,
    required this.planet,
    required this.time,
  });

  factory PlanetaryHoursModel.fromJson(Map<String, dynamic> json) {
    return PlanetaryHoursModel(
      color1: json['color1'],
      color2: json['color2'],
      is_current: json['is_current'],
      percentage: (json['percentage'] as num).toDouble(),
      planet: json['planet'],
      time: json['time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'color1': color1,
      'color2': color2,
      'percentage': percentage,
      'planet': planet,
      'time': time,
    };
  }

  PlanetaryHoursEntity toEntity() {
    return PlanetaryHoursEntity(
      color1: ColorUtil.hexToColor(color1),
      color2: ColorUtil.hexToColor(color2),
      percentage: percentage,
      isCurrent: is_current,
      planet: planet,
      time: time,
    );
  }
}
