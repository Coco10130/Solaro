part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus natalStatus;
  final HomeStatus planetaryStatus;
  final HomeStatus elementalStatus;
  final HomeStatus dailyGuidanceStatus;
  final HomeStatus cosmicInsightStatus;
  final HomeStatus lunarInfoStatus;

  final NatalSummaryEntity? natalSummary;
  final LunarInfoEntity? lunarInfo;
  final UserEntities? user;
  final List<PlanetaryHoursEntity>? planetaryHours;
  final ElementalInsightEntity? elementalInsight;
  final DailyGuidanceEntity? dailyGuidance;
  final CosmicInsightEntity? cosmicInsight;

  final String? errorMessage;

  const HomeState._({
    required this.natalStatus,
    required this.cosmicInsightStatus,
    required this.planetaryStatus,
    required this.elementalStatus,
    required this.lunarInfoStatus,
    required this.dailyGuidanceStatus,
    this.natalSummary,
    this.planetaryHours,
    this.user,
    this.dailyGuidance,
    this.lunarInfo,
    this.elementalInsight,
    this.cosmicInsight,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(
    natalStatus: HomeStatus.initial,
    cosmicInsightStatus: HomeStatus.initial,
    lunarInfoStatus: HomeStatus.initial,
    planetaryStatus: HomeStatus.initial,
    elementalStatus: HomeStatus.initial,
    dailyGuidanceStatus: HomeStatus.initial,
  );

  HomeState copyWith({
    HomeStatus? natalStatus,
    HomeStatus? cosmicInsightStatus,
    HomeStatus? dailyGuidanceStatus,
    HomeStatus? planetaryStatus,
    HomeStatus? lunarInfoStatus,
    UserEntities? user,
    HomeStatus? elementalStatus,
    List<PlanetaryHoursEntity>? planetaryHours,
    NatalSummaryEntity? natalSummary,
    LunarInfoEntity? lunarInfo,
    ElementalInsightEntity? elementalInsight,
    DailyGuidanceEntity? dailyGuidance,
    CosmicInsightEntity? cosmicInsight,
    String? errorMessage,
  }) {
    return HomeState._(
      natalStatus: natalStatus ?? this.natalStatus,
      lunarInfoStatus: lunarInfoStatus ?? this.lunarInfoStatus,
      cosmicInsightStatus: cosmicInsightStatus ?? this.cosmicInsightStatus,
      dailyGuidanceStatus: dailyGuidanceStatus ?? this.dailyGuidanceStatus,
      planetaryStatus: planetaryStatus ?? this.planetaryStatus,
      user: user ?? this.user,
      elementalStatus: elementalStatus ?? this.elementalStatus,
      lunarInfo: lunarInfo ?? this.lunarInfo,
      natalSummary: natalSummary ?? this.natalSummary,
      planetaryHours: planetaryHours ?? this.planetaryHours,
      elementalInsight: elementalInsight ?? this.elementalInsight,
      dailyGuidance: dailyGuidance ?? this.dailyGuidance,
      cosmicInsight: cosmicInsight ?? this.cosmicInsight,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    natalStatus,
    cosmicInsightStatus,
    lunarInfo,
    planetaryStatus,
    lunarInfoStatus,
    dailyGuidanceStatus,
    cosmicInsight,
    elementalStatus,
    user,
    natalSummary,
    planetaryHours,
    dailyGuidance,
    elementalInsight,
    errorMessage,
  ];
}
