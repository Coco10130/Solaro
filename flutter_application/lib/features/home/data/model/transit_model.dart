import 'package:flutter_application/features/home/domain/entity/transit_entity.dart';

class TransitModel extends TransitEntity {
  const TransitModel({
    required super.title,
    required super.category,
    required super.theme,
    required super.meaning,
    required super.guidance,
    required super.watchOutFor,
    required super.bestUse,
    required super.timing,
    required super.intensity,
    required super.astrologyDetails,
  });

  factory TransitModel.fromJson(Map<String, dynamic> json) {
    return TransitModel(
      title: json['title'],
      category: json['category'],
      theme: json['theme'],
      meaning: json['meaning'],
      guidance: json['guidance'],
      watchOutFor: json['watch_out_for'],
      bestUse: json['best_use'],
      timing: TransitTimingModel.fromJson(json['timing']),
      intensity: TransitIntensityModel.fromJson(json['intensity']),
      astrologyDetails: TransitAstrologyDetailsModel.fromJson(
        json['astrology_details'],
      ),
    );
  }
}

class TransitTimingModel extends TransitTimingEntity {
  const TransitTimingModel({
    required super.date,
    required super.isToday,
    required super.label,
    required super.time,
  });

  factory TransitTimingModel.fromJson(Map<String, dynamic> json) {
    return TransitTimingModel(
      date: json['date'],
      isToday: json['is_today'],
      label: json['label'],
      time: json['time'],
    );
  }
}

class TransitIntensityModel extends TransitIntensityEntity {
  const TransitIntensityModel({
    required super.level,
    required super.orb,
    required super.orbDisplay,
  });

  factory TransitIntensityModel.fromJson(Map<String, dynamic> json) {
    return TransitIntensityModel(
      level: json['level'],
      orb: (json['orb'] as num).toDouble(),
      orbDisplay: json['orb_display'],
    );
  }
}

class TransitAstrologyDetailsModel extends TransitAstrologyDetailsEntity {
  const TransitAstrologyDetailsModel({
    required super.aspect,
    required super.natalPlanet,
    required super.transitPlanet,
  });

  factory TransitAstrologyDetailsModel.fromJson(Map<String, dynamic> json) {
    return TransitAstrologyDetailsModel(
      aspect: json['aspect'],
      natalPlanet: json['natal_planet'],
      transitPlanet: json['transit_planet'],
    );
  }
}
