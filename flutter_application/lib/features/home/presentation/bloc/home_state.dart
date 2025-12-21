part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus natalStatus;
  final HomeStatus planetaryStatus;
  final HomeStatus elementalStatus;

  final NatalSummaryEntity? natalSummary;
  final List<PlanetaryHoursEntity>? planetaryHours;
  final ElementalInsightEntity? elementalInsight;
  final String? errorMessage;

  const HomeState._({
    required this.natalStatus,
    required this.planetaryStatus,
    required this.elementalStatus,
    this.natalSummary,
    this.planetaryHours,
    this.elementalInsight,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(
    natalStatus: HomeStatus.initial,
    planetaryStatus: HomeStatus.initial,
    elementalStatus: HomeStatus.initial,
  );

  HomeState copyWith({
    HomeStatus? natalStatus,
    HomeStatus? planetaryStatus,
    HomeStatus? elementalStatus,
    NatalSummaryEntity? natalSummary,
    List<PlanetaryHoursEntity>? planetaryHours,
    ElementalInsightEntity? elementalInsight,
    String? errorMessage,
  }) {
    return HomeState._(
      natalStatus: natalStatus ?? this.natalStatus,
      planetaryStatus: planetaryStatus ?? this.planetaryStatus,
      elementalStatus: elementalStatus ?? this.elementalStatus,
      natalSummary: natalSummary ?? this.natalSummary,
      planetaryHours: planetaryHours ?? this.planetaryHours,
      elementalInsight: elementalInsight ?? this.elementalInsight,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    natalStatus,
    planetaryStatus,
    elementalStatus,
    natalSummary,
    planetaryHours,
    elementalInsight,
    errorMessage,
  ];
}
