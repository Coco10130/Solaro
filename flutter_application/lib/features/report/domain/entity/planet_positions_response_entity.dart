import 'package:equatable/equatable.dart';

class PlanetPositionsResponseEntity extends Equatable {
  final MetaEntity meta;
  final List<PlanetPositionsEntity> planetPositions;

  const PlanetPositionsResponseEntity({
    required this.meta,
    required this.planetPositions,
  });

  @override
  List<Object?> get props => [meta, planetPositions];
}

class MetaEntity extends Equatable {
  final String houseSystem;
  final String system;

  const MetaEntity({required this.houseSystem, required this.system});

  @override
  List<Object?> get props => [houseSystem, system];
}

class PlanetPositionsEntity extends Equatable {
  final String dms;
  final String planet;
  final String role;
  final String sign;

  const PlanetPositionsEntity({
    required this.dms,
    required this.planet,
    required this.role,
    required this.sign,
  });

  @override
  List<Object?> get props => [dms, planet, role, sign];
}
