import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/transit_entity.dart';

enum TransitStateStatus { initial, loading, error, success }

class TransitState extends Equatable {
  final TransitStateStatus status;
  final String? errorMessage;
  final List<TransitEntity>? transitEntity;

  const TransitState({
    this.status = TransitStateStatus.initial,
    this.errorMessage,
    this.transitEntity,
  });

  TransitState copyWith({
    TransitStateStatus? status,
    String? errorMessage,
    List<TransitEntity>? transitEntity,
  }) {
    return TransitState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      transitEntity: transitEntity ?? this.transitEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, transitEntity];
}
