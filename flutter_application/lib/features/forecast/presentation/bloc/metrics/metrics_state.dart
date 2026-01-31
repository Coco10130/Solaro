import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/forecast/domain/entity/metrics_entity.dart';

enum MetricsStateStatus { initial, loading, success, failure }

class MetricsState extends Equatable {
  final MetricsStateStatus status;
  final String? errorMessage;
  final MetricsEntity? metricsEntity;

  const MetricsState({
    this.status = MetricsStateStatus.initial,
    this.errorMessage,
    this.metricsEntity,
  });

  MetricsState copyWith({
    MetricsStateStatus? status,
    String? errorMessage,
    MetricsEntity? metricsEntity,
  }) {
    return MetricsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      metricsEntity: metricsEntity ?? this.metricsEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, metricsEntity];
}
