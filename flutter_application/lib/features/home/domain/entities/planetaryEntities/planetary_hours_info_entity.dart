import 'package:flutter_application/features/home/domain/entities/planetaryEntities/current_hour_data_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/ruling_entity.dart';

class PlanetaryHoursInfoEntity {
  final String planet;
  final CurrentHourDataEntity currentHourDataEntity;
  final RulingEntity ruling;
  final List<String> bestFor;
  final List<String> avoid;

  PlanetaryHoursInfoEntity({
    required this.planet,
    required this.currentHourDataEntity,
    required this.ruling,
    required this.bestFor,
    required this.avoid,
  });
}
