import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/match_response_entity.dart';

enum MatchStateStatus { initial, loading, success, failure }

class MatchState extends Equatable {
  final MatchStateStatus status;
  final String? errorMessage;
  final MatchResponseEntity? matchResponseEntity;
  final double progress;

  const MatchState({
    this.status = MatchStateStatus.initial,
    this.errorMessage,
    this.matchResponseEntity,
    this.progress = 0.0,
  });

  MatchState copyWith({
    MatchStateStatus? status,
    String? errorMessage,
    MatchResponseEntity? matchResponseEntity,
    double? progress,
  }) {
    return MatchState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matchResponseEntity: matchResponseEntity ?? this.matchResponseEntity,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    matchResponseEntity,
    progress,
  ];
}
