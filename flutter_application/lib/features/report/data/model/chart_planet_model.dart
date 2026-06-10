import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';

class NatalChartModel extends NatalChartEntity {
  const NatalChartModel({required super.chartPlanet, required super.houseCusp});

  factory NatalChartModel.fromJson(Map<String, dynamic> json) {
    return NatalChartModel(
      chartPlanet: (json['chartPlanets'] as List)
          .map((e) => ChartPlanetModel.fromJson(e))
          .toList(),
      houseCusp: (json['houseCusps'] as List)
          .map((e) => HouseCuspModel.fromJson(e))
          .toList(),
    );
  }
}

class ChartPlanetModel extends ChartPlanetEntity {
  const ChartPlanetModel({
    required super.degree,
    required super.dms,
    required super.longitude,
    required super.name,
    required super.sign,
  });

  factory ChartPlanetModel.fromJson(Map<String, dynamic> json) {
    return ChartPlanetModel(
      degree: json['degree'],
      dms: json['dms'],
      longitude: json['longitude'],
      name: json['name'],
      sign: json['sign'],
    );
  }
}

class HouseCuspModel extends HouseCuspEntity {
  const HouseCuspModel({
    required super.degree,
    required super.dms,
    required super.house,
    required super.longitude,
    required super.sign,
  });

  factory HouseCuspModel.fromJson(Map<String, dynamic> json) {
    return HouseCuspModel(
      degree: json['degree'],
      dms: json['dms'],
      house: json['house'],
      longitude: json['longitude'],
      sign: json['sign'],
    );
  }
}
