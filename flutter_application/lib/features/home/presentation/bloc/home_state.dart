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
  final HomeStatus planetaryHoursInfoStatus;
  final HomeStatus cosmicTipsStatus;
  final HomeStatus userStatus;

  final NatalSummaryEntity? natalSummary;
  final LunarInfoEntity? lunarInfo;
  final UserEntities? user;
  final ElementalInsightEntity? elementalInsight;
  final DailyGuidanceEntity? dailyGuidance;
  final CosmicInsightEntity? cosmicInsight;
  final PlanetaryHoursInfoEntity? planetaryHoursInfo;
  final List<CosmicTipsEntity>? cosmicTips;
  final List<PlanetaryHoursEntity>? planetaryHours;

  final String? errorMessage;

  const HomeState._({
    required this.natalStatus,
    required this.userStatus,
    required this.cosmicInsightStatus,
    required this.planetaryStatus,
    required this.elementalStatus,
    required this.lunarInfoStatus,
    required this.dailyGuidanceStatus,
    required this.planetaryHoursInfoStatus,
    required this.cosmicTipsStatus,
    this.natalSummary,
    this.cosmicTips,
    this.planetaryHours,
    this.user,
    this.dailyGuidance,
    this.lunarInfo,
    this.elementalInsight,
    this.cosmicInsight,
    this.errorMessage,
    this.planetaryHoursInfo,
  });

  factory HomeState.initial() => const HomeState._(
    natalStatus: HomeStatus.initial,
    userStatus: HomeStatus.initial,
    cosmicInsightStatus: HomeStatus.initial,
    lunarInfoStatus: HomeStatus.initial,
    cosmicTipsStatus: HomeStatus.initial,
    planetaryStatus: HomeStatus.initial,
    elementalStatus: HomeStatus.initial,
    dailyGuidanceStatus: HomeStatus.initial,
    planetaryHoursInfoStatus: HomeStatus.initial,
  );

  HomeState copyWith({
    HomeStatus? natalStatus,
    HomeStatus? userStatus,
    HomeStatus? cosmicInsightStatus,
    HomeStatus? dailyGuidanceStatus,
    HomeStatus? planetaryStatus,
    HomeStatus? cosmicTipsStatus,
    HomeStatus? lunarInfoStatus,
    UserEntities? user,
    HomeStatus? elementalStatus,
    HomeStatus? planetaryHoursInfoStatus,
    List<PlanetaryHoursEntity>? planetaryHours,
    NatalSummaryEntity? natalSummary,
    LunarInfoEntity? lunarInfo,
    List<CosmicTipsEntity>? cosmicTips,
    ElementalInsightEntity? elementalInsight,
    DailyGuidanceEntity? dailyGuidance,
    CosmicInsightEntity? cosmicInsight,
    String? errorMessage,
    PlanetaryHoursInfoEntity? planetaryHoursInfo,
  }) {
    return HomeState._(
      userStatus: userStatus ?? this.userStatus,
      natalStatus: natalStatus ?? this.natalStatus,
      lunarInfoStatus: lunarInfoStatus ?? this.lunarInfoStatus,
      cosmicInsightStatus: cosmicInsightStatus ?? this.cosmicInsightStatus,
      dailyGuidanceStatus: dailyGuidanceStatus ?? this.dailyGuidanceStatus,
      planetaryStatus: planetaryStatus ?? this.planetaryStatus,
      cosmicTipsStatus: cosmicTipsStatus ?? this.cosmicTipsStatus,
      user: user ?? this.user,
      elementalStatus: elementalStatus ?? this.elementalStatus,
      lunarInfo: lunarInfo ?? this.lunarInfo,
      planetaryHoursInfoStatus:
          planetaryHoursInfoStatus ?? this.planetaryHoursInfoStatus,
      natalSummary: natalSummary ?? this.natalSummary,
      planetaryHours: planetaryHours ?? this.planetaryHours,
      elementalInsight: elementalInsight ?? this.elementalInsight,
      dailyGuidance: dailyGuidance ?? this.dailyGuidance,
      cosmicInsight: cosmicInsight ?? this.cosmicInsight,
      planetaryHoursInfo: planetaryHoursInfo ?? this.planetaryHoursInfo,
      cosmicTips: cosmicTips ?? this.cosmicTips,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    userStatus,
    natalStatus,
    cosmicInsightStatus,
    lunarInfo,
    planetaryStatus,
    lunarInfoStatus,
    dailyGuidanceStatus,
    cosmicInsight,
    cosmicTips,
    cosmicTipsStatus,
    elementalStatus,
    user,
    natalSummary,
    planetaryHours,
    dailyGuidance,
    elementalInsight,
    errorMessage,
    planetaryHoursInfoStatus,
    planetaryHoursInfo,
  ];
}
