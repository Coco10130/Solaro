import 'package:equatable/equatable.dart';

import '../../../domain/entity/match_history_response_entity.dart';

enum MatchHistoryStateStatus { initial, loading, success, failure }

class MatchHistoryState extends Equatable {
  final MatchHistoryStateStatus status;
  final String? errorMessage;
  final List<MatchHistoryResponseEntity>? matchHistoryResponseEntity;

  const MatchHistoryState({
    this.status = MatchHistoryStateStatus.initial,
    this.errorMessage,
    this.matchHistoryResponseEntity,
  });

  MatchHistoryState copyWith({
    MatchHistoryStateStatus? status,
    String? errorMessage,
    List<MatchHistoryResponseEntity>? matchHistoryResponseEntity,
  }) {
    return MatchHistoryState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matchHistoryResponseEntity:
          matchHistoryResponseEntity ?? this.matchHistoryResponseEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, matchHistoryResponseEntity];
}
