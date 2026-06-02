import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';

enum NatalChartStateStatus { initial, loading, success, failure }

class NatalChartState extends Equatable {
  final NatalChartStateStatus? status;
  final String? errorMessage;
  final NatalChartEntity? entity;

  const NatalChartState({required this.status, this.errorMessage, this.entity});

  NatalChartState copyWith({
    NatalChartStateStatus? status,
    String? errorMessage,
    NatalChartEntity? entity,
  }) {
    return NatalChartState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity];
}
