import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';

enum MatchDetailsStateStatus { initial, loading, success, failure }

class MatchDetailsState extends Equatable {
  final MatchDetailsStateStatus status;
  final String? errorMessage;
  final MatchEntity? matchEntity;

  const MatchDetailsState({
    this.status = MatchDetailsStateStatus.initial,
    this.errorMessage,
    this.matchEntity,
  });

  MatchDetailsState copyWith({
    MatchDetailsStateStatus? status,
    String? errorMessage,
    MatchEntity? matchEntity,
  }) {
    return MatchDetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matchEntity: matchEntity ?? this.matchEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    matchEntity,
  ];
}
