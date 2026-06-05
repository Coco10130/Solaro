import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/match_response_entity.dart';

enum MatchStateStatus { initial, loading, success, failure }

class MatchState extends Equatable {
  final MatchStateStatus status;
  final String? errorMessage;
  final MatchResponseEntity? matchResponseEntity;

  const MatchState({
    this.status = MatchStateStatus.initial,
    this.errorMessage,
    this.matchResponseEntity,
  });

  MatchState copyWith({
    MatchStateStatus? status,
    String? errorMessage,
    MatchResponseEntity? matchResponseEntity,
  }) {
    return MatchState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matchResponseEntity: matchResponseEntity ?? this.matchResponseEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    matchResponseEntity,
  ];
}
