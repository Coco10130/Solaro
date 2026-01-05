import 'package:flutter_application/features/home/data/model/planetaryHours/ruling_model.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_info_entity.dart';

import 'current_hour_data_model.dart';

class PlanetaryHoursInfoModel {
  final String planet;
  final CurrentHourDataModel currentHourDataModel;
  final RulingModel rulingModel;
  final List<String> bestFor;
  final List<String> avoid;

  PlanetaryHoursInfoModel({
    required this.planet,
    required this.currentHourDataModel,
    required this.rulingModel,
    required this.bestFor,
    required this.avoid,
  });

  factory PlanetaryHoursInfoModel.fromJson(Map<String, dynamic> json) {
    return PlanetaryHoursInfoModel(
      planet: json['planet'],
      currentHourDataModel: CurrentHourDataModel.fromJson(
        json['currentHourData'],
      ),
      rulingModel: RulingModel.fromJson(json['ruling']),
      bestFor: List<String>.from(json['bestFor']),
      avoid: List<String>.from(json['avoid']),
    );
  }

  PlanetaryHoursInfoEntity toEntity() {
    return PlanetaryHoursInfoEntity(
      planet: planet,
      currentHourDataEntity: currentHourDataModel.toEntity(),
      ruling: rulingModel.toEntity(),
      bestFor: bestFor,
      avoid: avoid,
    );
  }
}
