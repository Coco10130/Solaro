import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';

class PlanetaryHoursModel extends PlanetaryHoursEntity {
  const PlanetaryHoursModel({
    required super.color1,
    required super.color2,
    required super.percentage,
    required super.planet,
    required super.isCurrent,
    required super.time,
  });

  factory PlanetaryHoursModel.fromJson(Map<String, dynamic> json) {
    return PlanetaryHoursModel(
      color1: json['color1'],
      color2: json['color2'],
      isCurrent: json['is_current'],
      percentage: (json['percentage'] as num).toDouble(),
      planet: json['planet'],
      time: json['time'],
    );
  }
}
