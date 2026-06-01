import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/natal_planet_details_entity.dart';

enum NatalPlanetDetailsStateStatus { initial, loading, success, failure }

class NatalPlanetDetailsState extends Equatable {
  final NatalPlanetDetailsStateStatus? status;
  final String? errorMessage;
  final NatalPlanetDetailsEntity? entity;

  const NatalPlanetDetailsState({
    required this.status,
    this.errorMessage,
    this.entity,
  });

  NatalPlanetDetailsState copyWith({
    NatalPlanetDetailsStateStatus? status,
    String? errorMessage,
    NatalPlanetDetailsEntity? entity,
  }) {
    return NatalPlanetDetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity];
}
