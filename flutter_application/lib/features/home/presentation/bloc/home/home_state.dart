import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';

enum HomeStateStatus { initial, loading, success, failed }

class HomeState extends Equatable {
  final HomeStateStatus status;
  final HomeStateStatus? dailyStatusStatus;

  final String? errorMessage;

  final NatalSummaryEntity? natalSummaryEntity;
  final LunarInfoEntity? dailyStatusEntity;
  final List<CosmicTipsEntity>? cosmicTipsEntity;

  const HomeState({
    this.status = HomeStateStatus.initial,
    this.dailyStatusStatus,
    this.errorMessage,
    this.natalSummaryEntity,
    this.dailyStatusEntity,
    this.cosmicTipsEntity,
  });

  HomeState copyWith({
    HomeStateStatus? status,
    HomeStateStatus? dailyStatusStatus,
    String? errorMessage,
    NatalSummaryEntity? natalSummaryEntity,
    LunarInfoEntity? dailyStatusEntity,
    List<CosmicTipsEntity>? cosmicTipsEntity,
  }) {
    return HomeState(
      status: status ?? this.status,
      dailyStatusStatus: dailyStatusStatus ?? this.dailyStatusStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      natalSummaryEntity: natalSummaryEntity ?? this.natalSummaryEntity,
      dailyStatusEntity: dailyStatusEntity ?? this.dailyStatusEntity,
      cosmicTipsEntity: cosmicTipsEntity ?? this.cosmicTipsEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    dailyStatusStatus,
    errorMessage,
    natalSummaryEntity,
    dailyStatusEntity,
    cosmicTipsEntity,
  ];
}
