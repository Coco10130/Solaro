part of 'home_bloc.dart';

@immutable
abstract class HomeEvent {}

class FetchNatalSummaryEvent extends HomeEvent {}

class FetchPlanetaryHoursEvent extends HomeEvent {}

class FetchElementalInsightEvent extends HomeEvent {}

class FetchDailyGuidanceEvent extends HomeEvent {}

class LoadHomeUserEvent extends HomeEvent {}

class FetchCosmicInsightEvent extends HomeEvent {}

class FetchLunarInfoEvent extends HomeEvent {}

class FetchPlanetaryHoursInfoEvent extends HomeEvent {
  final String planet;

  FetchPlanetaryHoursInfoEvent({required this.planet});
}

class FetchCosmicTipsEvent extends HomeEvent {}

class FetchUserEvent extends HomeEvent {}
