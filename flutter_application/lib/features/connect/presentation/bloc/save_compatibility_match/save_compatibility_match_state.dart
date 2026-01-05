import 'package:equatable/equatable.dart';

enum SaveCompatibilityMatchStateStatus { initial, loading, success, failed }

class SaveCompatibilityMatchState extends Equatable {
  final SaveCompatibilityMatchStateStatus status;
  final String? errorMessage;

  const SaveCompatibilityMatchState({
    this.status = SaveCompatibilityMatchStateStatus.initial,
    this.errorMessage,
  });

  SaveCompatibilityMatchState copyWith({
    SaveCompatibilityMatchStateStatus? status,
    String? errorMessage,
  }) {
    return SaveCompatibilityMatchState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
