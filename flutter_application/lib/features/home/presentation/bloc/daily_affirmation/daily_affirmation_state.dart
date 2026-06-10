import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/daily_affirmation_entity.dart';

enum DailyAffirmationStateStatus { initial, loading, success, failure }

class DailyAffirmationState extends Equatable {
  final DailyAffirmationStateStatus status;
  final String? errorMessage;
  final DailyAffirmationEntity? affirmation;

  const DailyAffirmationState({
    this.status = DailyAffirmationStateStatus.initial,
    this.errorMessage,
    this.affirmation,
  });

  DailyAffirmationState copyWith({
    DailyAffirmationStateStatus? status,
    String? errorMessage,
    DailyAffirmationEntity? affirmation,
  }) {
    return DailyAffirmationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      affirmation: affirmation ?? this.affirmation,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, affirmation];
}
