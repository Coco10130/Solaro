abstract class SearchPlacesEvent {}

class SearchEvent extends SearchPlacesEvent {
  final String query;

  SearchEvent({required this.query});
}

class ClearSearchEvent extends SearchPlacesEvent {}
