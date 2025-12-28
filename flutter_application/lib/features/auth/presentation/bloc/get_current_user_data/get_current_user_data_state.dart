import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

enum GetCurrentUserDataStateStatus { initial, loading, success, failure }

class GetCurrentUserDataState extends Equatable {
  final GetCurrentUserDataStateStatus status;
  final UserEntity? user;
  final String? errorMessage;

  const GetCurrentUserDataState({
    this.status = GetCurrentUserDataStateStatus.initial,
    this.user,
    this.errorMessage,
  });

  GetCurrentUserDataState copyWith({
    GetCurrentUserDataStateStatus? status,
    String? errorMessage,
    UserEntity? user,
  }) {
    return GetCurrentUserDataState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage];
}
