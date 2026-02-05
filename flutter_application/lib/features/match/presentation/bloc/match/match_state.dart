import 'package:equatable/equatable.dart';

import '../../../domain/entity/match_entity.dart';

enum MatchStateStatus { initial, loading, success, failure }

class MatchState extends Equatable {
  final MatchStateStatus status;
  final String? errorMessage;
  final MatchEntity? matchEntity;

  const MatchState({
    this.status = MatchStateStatus.initial,
    this.errorMessage,
    this.matchEntity,
  });

  MatchState copyWith({
    MatchStateStatus? status,
    String? errorMessage,
    MatchEntity? matchEntity,
  }) {
    return MatchState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matchEntity: matchEntity ?? this.matchEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, matchEntity];
}
