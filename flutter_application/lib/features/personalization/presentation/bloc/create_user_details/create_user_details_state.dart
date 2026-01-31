import 'package:equatable/equatable.dart';

enum CreateUserDetailsStateStatus { initial, loading, success, failure }

class CreateUserDetailsState extends Equatable {
  final CreateUserDetailsStateStatus status;
  final double progress;
  final String? errorMessage;

  const CreateUserDetailsState({
    required this.status,
    this.progress = 0.0,
    this.errorMessage,
  });

  CreateUserDetailsState copyWith({
    CreateUserDetailsStateStatus? status,
    double? progress,
    String? errorMessage,
  }) {
    return CreateUserDetailsState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, progress, errorMessage];
}
