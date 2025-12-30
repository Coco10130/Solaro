import 'package:equatable/equatable.dart';

enum PersonalizationStateStatus { initial, loading, success, failed }

class PersonalizationState extends Equatable {
  final PersonalizationStateStatus? status;
  final double progress;
  final String? errorMessage;

  const PersonalizationState({
    this.status,
    this.progress = 0.0,
    this.errorMessage,
  });

  PersonalizationState copyWith({
    PersonalizationStateStatus? status,
    double? progress,
    String? errorMessage,
  }) {
    return PersonalizationState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, progress, errorMessage];
}
