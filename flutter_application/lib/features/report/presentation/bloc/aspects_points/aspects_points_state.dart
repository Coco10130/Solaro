import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/aspects_points_response_entity.dart';

enum AspectsPointsStateStatus { initial, loading, success, error }

class AspectsPointsState extends Equatable {
  final AspectsPointsStateStatus status;
  final String? errorMessage;
  final AspectsPointsResponseEntity? aspectsPointsResponseEntity;

  const AspectsPointsState({
    this.status = AspectsPointsStateStatus.initial,
    this.errorMessage,
    this.aspectsPointsResponseEntity,
  });

  AspectsPointsState copyWith({
    AspectsPointsStateStatus? status,
    String? errorMessage,
    AspectsPointsResponseEntity? aspectsPointsResponseEntity,
  }) {
    return AspectsPointsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      aspectsPointsResponseEntity:
          aspectsPointsResponseEntity ?? this.aspectsPointsResponseEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    aspectsPointsResponseEntity,
  ];
}
