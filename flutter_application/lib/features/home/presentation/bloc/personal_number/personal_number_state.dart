import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/personal_number_entity.dart';

enum PersonalNumberStateStatus { initial, loading, success, error }

class PersonalNumberState extends Equatable {
  final PersonalNumberStateStatus status;
  final String? errorMessage;
  final PersonalNumberEntity? personalNumberEntity;

  const PersonalNumberState({
    this.status = PersonalNumberStateStatus.initial,
    this.errorMessage,
    this.personalNumberEntity,
  });

  PersonalNumberState copyWith({
    PersonalNumberStateStatus? status,
    String? errorMessage,
    PersonalNumberEntity? personalNumberEntity,
  }) {
    return PersonalNumberState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      personalNumberEntity: personalNumberEntity ?? this.personalNumberEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, personalNumberEntity];
}
