import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';

class PlanetPositionsResponseModel extends PlanetPositionsResponseEntity {
  const PlanetPositionsResponseModel({
    required super.meta,
    required super.planetPositions,
  });

  factory PlanetPositionsResponseModel.fromJson(Map<String, dynamic> json) {
    return PlanetPositionsResponseModel(
      meta: MetaModel.fromJson(json['meta']),
      planetPositions: (json['positions'] as List)
          .map((e) => PlanetPositionsModel.fromJson(e))
          .toList(),
    );
  }
}

class MetaModel extends MetaEntity {
  const MetaModel({required super.houseSystem, required super.system});

  factory MetaModel.fromJson(Map<String, dynamic> json) {
    return MetaModel(houseSystem: json['house_system'], system: json['system']);
  }
}

class PlanetPositionsModel extends PlanetPositionsEntity {
  const PlanetPositionsModel({
    required super.dms,
    required super.planet,
    required super.role,
    required super.sign,
  });

  factory PlanetPositionsModel.fromJson(Map<String, dynamic> json) {
    return PlanetPositionsModel(
      dms: json['dms'],
      planet: json['planet'],
      role: json['role'],
      sign: json['sign'],
    );
  }
}
