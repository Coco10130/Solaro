import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/ascendant_response_entity.dart';

enum AscendantStateStatus { initial, loading, success, failure }

class AscendantState extends Equatable {
  final AscendantStateStatus status;
  final String? errorMessage;
  final AscendantResponseEntity? ascendantResponseEntity;

  const AscendantState({
    this.status = AscendantStateStatus.initial,
    this.errorMessage,
    this.ascendantResponseEntity,
  });

  AscendantState copyWith({
    AscendantStateStatus? status,
    String? errorMessage,
    AscendantResponseEntity? ascendantResponseEntity,
  }) {
    return AscendantState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      ascendantResponseEntity:
          ascendantResponseEntity ?? this.ascendantResponseEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, ascendantResponseEntity];
}
