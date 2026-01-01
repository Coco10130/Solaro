import 'package:flutter_application/features/home/domain/entity/planetary_hours_info_entity.dart';

class PlanetaryHoursInfoModel extends PlanetaryHoursInfoEntity {
  const PlanetaryHoursInfoModel({
    required super.planet,
    required super.currentHourData,
    required super.ruling,
    required super.bestFor,
    required super.avoid,
  });

  factory PlanetaryHoursInfoModel.fromJson(Map<String, dynamic> json) {
    return PlanetaryHoursInfoModel(
      planet: json['planet'],
      currentHourData: CurrentHourDataModel.fromJson(json['currentHourData']),
      ruling: RulingModel.fromJson(json['ruling']),
      bestFor: List<String>.from(json['bestFor']),
      avoid: List<String>.from(json['avoid']),
    );
  }
}

class CurrentHourDataModel extends CurrentHourDataEntity {
  const CurrentHourDataModel({
    required super.isCurrent,
    required super.time,
    required super.elapsedMinutes,
    required super.remainingMinutes,
    required super.progressPercent,
    required super.isDay,
    required super.color1,
    required super.color2,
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
}

class RulingModel extends RulingEntity {
  const RulingModel({required super.title, required super.description});

  factory RulingModel.fromJson(Map<String, dynamic> json) {
    return RulingModel(title: json['title'], description: json['description']);
  }
}
