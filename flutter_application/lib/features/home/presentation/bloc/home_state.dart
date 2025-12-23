part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus natalStatus;
  final HomeStatus planetaryStatus;
  final HomeStatus elementalStatus;
  final HomeStatus dailyGuidanceStatus;

  final NatalSummaryEntity? natalSummary;
  final UserEntities? user;
  final List<PlanetaryHoursEntity>? planetaryHours;
  final ElementalInsightEntity? elementalInsight;
  final DailyGuidanceEntity? dailyGuidance;
  final String? errorMessage;

  const HomeState._({
    required this.natalStatus,
    required this.planetaryStatus,
    required this.elementalStatus,
    required this.dailyGuidanceStatus,
    this.natalSummary,
    this.planetaryHours,
    this.user,
    this.dailyGuidance,
    this.elementalInsight,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(
    natalStatus: HomeStatus.initial,
    planetaryStatus: HomeStatus.initial,
    elementalStatus: HomeStatus.initial,
    dailyGuidanceStatus: HomeStatus.initial,
  );

  HomeState copyWith({
    HomeStatus? natalStatus,
    HomeStatus? dailyGuidanceStatus,
    HomeStatus? planetaryStatus,
    UserEntities? user,
    HomeStatus? elementalStatus,
    List<PlanetaryHoursEntity>? planetaryHours,
    NatalSummaryEntity? natalSummary,
    ElementalInsightEntity? elementalInsight,
    DailyGuidanceEntity? dailyGuidance,
    String? errorMessage,
  }) {
    return HomeState._(
      natalStatus: natalStatus ?? this.natalStatus,
      dailyGuidanceStatus: dailyGuidanceStatus ?? this.dailyGuidanceStatus,
      planetaryStatus: planetaryStatus ?? this.planetaryStatus,
      user: user ?? this.user,
      elementalStatus: elementalStatus ?? this.elementalStatus,
      natalSummary: natalSummary ?? this.natalSummary,
      planetaryHours: planetaryHours ?? this.planetaryHours,
      elementalInsight: elementalInsight ?? this.elementalInsight,
      dailyGuidance: dailyGuidance ?? this.dailyGuidance,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    natalStatus,
    planetaryStatus,
    dailyGuidanceStatus,
    elementalStatus,
    user,
    natalSummary,
    planetaryHours,
    dailyGuidance,
    elementalInsight,
    errorMessage,
  ];
}
