import 'package:flutter_application/features/report/domain/entity/natal_planet_details_entity.dart';

class NatalPlanetDetailsModel extends NatalPlanetDetailsEntity {
  const NatalPlanetDetailsModel({
    required super.planet,
    required super.role,
    required super.sign,
    required super.degree,
    required super.dms,
    required super.element,
    required super.quality,
    required super.house,
    required super.isRetrograde,
    required super.interpretations,
  });

  factory NatalPlanetDetailsModel.fromJson(Map<String, dynamic> json) {
    return NatalPlanetDetailsModel(
      planet: json['planet'],
      role: json['role'],
      sign: json['sign'],
      degree: json['degree'],
      dms: json['dms'],
      element: json['element'],
      quality: json['quality'],
      house: json['house'],
      isRetrograde: json['isRetrograde'],
      interpretations: InterpretationsModel.fromJson(json['interpretations']),
    );
  }
}

class InterpretationsModel extends InterpretationsEntity {
  const InterpretationsModel({
    required super.planetMeaning,
    required super.inSign,
    required super.inHouse,
  });

  factory InterpretationsModel.fromJson(Map<String, dynamic> json) {
    return InterpretationsModel(
      planetMeaning: json['planetMeaning'],
      inSign: json['inSign'],
      inHouse: json['inHouse'],
    );
  }
}
