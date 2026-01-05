import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

enum CheckCompatibilityStateStatus { initial, loading, success, failed }

class CheckCompatibilityState extends Equatable {
  final CheckCompatibilityStateStatus status;
  final String? errorMessage;
  final CheckCompatibilityEntity? entity;
  final CheckCompatibilityResponseEntity? response;
  final double progress;

  const CheckCompatibilityState({
    this.status = CheckCompatibilityStateStatus.initial,
    this.errorMessage,
    this.entity,
    this.response,
    this.progress = 0.0,
  });

  CheckCompatibilityState copyWith({
    CheckCompatibilityStateStatus? status,
    String? errorMessage,
    CheckCompatibilityEntity? entity,
    CheckCompatibilityResponseEntity? response,
    double? progress,
  }) {
    return CheckCompatibilityState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      response: response ?? this.response,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity, response, progress];
}
