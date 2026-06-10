import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/forecast/domain/entity/challenge_entity.dart';

enum ChallengeStateStatus { initial, loading, success, error }

class ChallengeState extends Equatable {
  final ChallengeStateStatus status;
  final String? errorMessage;
  final ChallengeEntity? challengeEntity;

  const ChallengeState({
    this.status = ChallengeStateStatus.initial,
    this.errorMessage,
    this.challengeEntity,
  });

  ChallengeState copyWith({
    ChallengeStateStatus? status,
    String? errorMessage,
    ChallengeEntity? challengeEntity,
  }) {
    return ChallengeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      challengeEntity: challengeEntity ?? this.challengeEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, challengeEntity];
}
