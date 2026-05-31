import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';

class ChartPlanetModel extends ChartPlanetEntity {
  const ChartPlanetModel({required super.name, required super.longitude});

  factory ChartPlanetModel.fromJson(Map<String, dynamic> json) {
    return ChartPlanetModel(name: json['name'], longitude: json['longitude']);
  }
}
