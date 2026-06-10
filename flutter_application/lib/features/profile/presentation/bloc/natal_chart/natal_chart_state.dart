import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/profile/domain/entity/natal_chart_response_entity.dart';

enum NatalChartStateStatus { initial, loading, success, error }

class NatalChartState extends Equatable {
  final NatalChartStateStatus status;
  final String? errorMessage;
  final NatalChartResponseEntity? natalChartResponseEntity;

  const NatalChartState({
    this.status = NatalChartStateStatus.initial,
    this.errorMessage,
    this.natalChartResponseEntity,
  });

  NatalChartState copyWith({
    NatalChartStateStatus? status,
    String? errorMessage,
    NatalChartResponseEntity? natalChartResponseEntity,
  }) {
    return NatalChartState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      natalChartResponseEntity:
          natalChartResponseEntity ?? this.natalChartResponseEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, natalChartResponseEntity];
}
