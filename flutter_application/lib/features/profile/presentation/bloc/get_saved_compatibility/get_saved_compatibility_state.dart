import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';

enum GetSavedCompatibilityStateStatus { initial, loading, success, failed }

class GetSavedCompatibilityState extends Equatable {
  final GetSavedCompatibilityStateStatus status;
  final List<SavedCompatibilityEntity>? entity;
  final String? errorMessage;

  const GetSavedCompatibilityState({
    this.status = GetSavedCompatibilityStateStatus.initial,
    this.entity,
    this.errorMessage,
  });

  GetSavedCompatibilityState copyWith({
    GetSavedCompatibilityStateStatus? status,
    List<SavedCompatibilityEntity>? entity,
    String? errorMessage,
  }) {
    return GetSavedCompatibilityState(
      status: status ?? this.status,
      entity: entity ?? this.entity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, entity, errorMessage];
}
