import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

enum CurrentUserStateStatus { initial, loading, success, failure }

class CurrentUserState extends Equatable {
  final CurrentUserStateStatus status;
  final String? errorMessage;
  final UserEntity? userEntity;

  const CurrentUserState({
    this.status = CurrentUserStateStatus.initial,
    this.errorMessage,
    this.userEntity,
  });

  CurrentUserState copyWith({
    CurrentUserStateStatus? status,
    String? errorMessage,
    UserEntity? userEntity,
  }) {
    return CurrentUserState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      userEntity: userEntity ?? this.userEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, userEntity];
}
