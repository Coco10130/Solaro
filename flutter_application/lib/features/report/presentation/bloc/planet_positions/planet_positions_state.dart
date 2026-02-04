import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';

enum PlanetPositionsStateStatus { initial, loading, success, failure }

class PlanetPositionsState extends Equatable {
  final PlanetPositionsStateStatus status;
  final String? errorMessage;
  final PlanetPositionsResponseEntity? planetPositionsResponseEntity;

  const PlanetPositionsState({
    this.status = PlanetPositionsStateStatus.initial,
    this.errorMessage,
    this.planetPositionsResponseEntity,
  });

  PlanetPositionsState copyWith({
    PlanetPositionsStateStatus? status,
    String? errorMessage,
    PlanetPositionsResponseEntity? planetPositionsResponseEntity,
  }) {
    return PlanetPositionsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      planetPositionsResponseEntity:
          planetPositionsResponseEntity ?? this.planetPositionsResponseEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    planetPositionsResponseEntity,
  ];
}
