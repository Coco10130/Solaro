abstract class HomeEvent {}

class FetchNatalSummaryEvent extends HomeEvent {}

class FetchDailyStatusEvent extends HomeEvent {}

class FetchCosmicTipsEvent extends HomeEvent {}

class FetchPlanetaryHoursEvent extends HomeEvent {}

class FetchDailyComicInsightsEvent extends HomeEvent {}

class FetchElementalInsightEvent extends HomeEvent {}

class FetchDailyGuidanceEvent extends HomeEvent {}

class FetchPlanetaryHoursInfoEvent extends HomeEvent {
  final String planet;

  FetchPlanetaryHoursInfoEvent({required this.planet});
}
