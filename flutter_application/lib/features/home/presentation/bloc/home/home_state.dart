import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';

enum HomeStateStatus { initial, loading, success, failed }

class HomeState extends Equatable {
  final HomeStateStatus natalSummaryStatus;
  final HomeStateStatus dailyStatusStatus;
  final HomeStateStatus cosmicTipsStatus;
  final HomeStateStatus planetaryHoursStatus;
  final HomeStateStatus dailyCosmicInsightStatus;
  final HomeStateStatus elementalInsightStatus;
  final HomeStateStatus dailyGuidanceStatus;

  final String? errorMessage;

  final NatalSummaryEntity? natalSummaryEntity;
  final LunarInfoEntity? dailyStatusEntity;
  final List<CosmicTipsEntity>? cosmicTipsEntity;
  final List<PlanetaryHoursEntity>? planetaryHoursEntity;
  final DailyCosmicInsightEntity? dailyCosmicInsightEntity;
  final ElementalInsightEntity? elementalInsightEntity;
  final DailyGuidanceEntity? dailyGuidanceEntity;

  const HomeState({
    this.natalSummaryStatus = HomeStateStatus.initial,
    this.dailyStatusStatus = HomeStateStatus.initial,
    this.cosmicTipsStatus = HomeStateStatus.initial,
    this.planetaryHoursStatus = HomeStateStatus.initial,
    this.dailyCosmicInsightStatus = HomeStateStatus.initial,
    this.elementalInsightStatus = HomeStateStatus.initial,
    this.dailyGuidanceStatus = HomeStateStatus.initial,
    this.errorMessage,
    this.natalSummaryEntity,
    this.dailyStatusEntity,
    this.cosmicTipsEntity,
    this.planetaryHoursEntity,
    this.dailyCosmicInsightEntity,
    this.elementalInsightEntity,
    this.dailyGuidanceEntity,
  });

  // Helper getter to check if essential data is loaded
  bool get isHomeDataLoaded =>
      natalSummaryStatus == HomeStateStatus.success &&
      dailyStatusStatus == HomeStateStatus.success &&
      cosmicTipsStatus == HomeStateStatus.success &&
      dailyCosmicInsightStatus == HomeStateStatus.success &&
      elementalInsightStatus == HomeStateStatus.success &&
      dailyGuidanceStatus == HomeStateStatus.success;

  // Helper getter to check if any request is still loading
  bool get isLoading =>
      natalSummaryStatus == HomeStateStatus.loading ||
      dailyStatusStatus == HomeStateStatus.loading ||
      cosmicTipsStatus == HomeStateStatus.loading ||
      dailyCosmicInsightStatus == HomeStateStatus.loading ||
      elementalInsightStatus == HomeStateStatus.loading ||
      dailyGuidanceStatus == HomeStateStatus.loading;

  HomeState copyWith({
    HomeStateStatus? natalSummaryStatus,
    HomeStateStatus? dailyStatusStatus,
    HomeStateStatus? cosmicTipsStatus,
    HomeStateStatus? planetaryHoursStatus,
    HomeStateStatus? dailyCosmicInsightStatus,
    HomeStateStatus? elementalInsightStatus,
    HomeStateStatus? dailyGuidanceStatus,
    String? errorMessage,
    NatalSummaryEntity? natalSummaryEntity,
    LunarInfoEntity? dailyStatusEntity,
    List<CosmicTipsEntity>? cosmicTipsEntity,
    List<PlanetaryHoursEntity>? planetaryHoursEntity,
    DailyCosmicInsightEntity? dailyCosmicInsightEntity,
    ElementalInsightEntity? elementalInsightEntity,
    DailyGuidanceEntity? dailyGuidanceEntity,
  }) {
    return HomeState(
      natalSummaryStatus: natalSummaryStatus ?? this.natalSummaryStatus,
      dailyStatusStatus: dailyStatusStatus ?? this.dailyStatusStatus,
      cosmicTipsStatus: cosmicTipsStatus ?? this.cosmicTipsStatus,
      planetaryHoursStatus: planetaryHoursStatus ?? this.planetaryHoursStatus,
      dailyCosmicInsightStatus:
          dailyCosmicInsightStatus ?? this.dailyCosmicInsightStatus,
      elementalInsightStatus:
          elementalInsightStatus ?? this.elementalInsightStatus,
      dailyGuidanceStatus: dailyGuidanceStatus ?? this.dailyGuidanceStatus,
      errorMessage: errorMessage ?? this.errorMessage,
      natalSummaryEntity: natalSummaryEntity ?? this.natalSummaryEntity,
      dailyStatusEntity: dailyStatusEntity ?? this.dailyStatusEntity,
      cosmicTipsEntity: cosmicTipsEntity ?? this.cosmicTipsEntity,
      planetaryHoursEntity: planetaryHoursEntity ?? this.planetaryHoursEntity,
      dailyCosmicInsightEntity:
          dailyCosmicInsightEntity ?? this.dailyCosmicInsightEntity,
      elementalInsightEntity:
          elementalInsightEntity ?? this.elementalInsightEntity,
      dailyGuidanceEntity: dailyGuidanceEntity ?? this.dailyGuidanceEntity,
    );
  }

  @override
  List<Object?> get props => [
    natalSummaryStatus,
    dailyStatusStatus,
    cosmicTipsStatus,
    planetaryHoursStatus,
    dailyCosmicInsightStatus,
    elementalInsightStatus,
    dailyGuidanceStatus,
    errorMessage,
    natalSummaryEntity,
    dailyStatusEntity,
    cosmicTipsEntity,
    planetaryHoursEntity,
    dailyCosmicInsightEntity,
    elementalInsightEntity,
    dailyGuidanceEntity,
  ];
}
