import 'package:equatable/equatable.dart';

enum CreateUserDetailsStateStatus { initial, loading, success, failure }

class CreateUserDetailsState extends Equatable {
  final CreateUserDetailsStateStatus status;
  final String? errorMessage;

  const CreateUserDetailsState({
    required this.status,
    this.errorMessage,
  });

  CreateUserDetailsState copyWith({
    CreateUserDetailsStateStatus? status,
    String? errorMessage,
  }) {
    return CreateUserDetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
