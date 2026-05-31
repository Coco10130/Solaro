import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';

enum ChartPlanetStateStatus { initial, loading, success, failure }

class ChartPlanetState extends Equatable {
  final ChartPlanetStateStatus? status;
  final String? errorMessage;
  final List<ChartPlanetEntity>? entity;

  const ChartPlanetState({
    required this.status,
    this.errorMessage,
    this.entity,
  });

  ChartPlanetState copyWith({
    ChartPlanetStateStatus? status,
    String? errorMessage,
    List<ChartPlanetEntity>? entity,
  }) {
    return ChartPlanetState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity];
}
