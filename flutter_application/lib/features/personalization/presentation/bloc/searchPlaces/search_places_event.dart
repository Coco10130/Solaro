abstract class SearchPlacesEvent {}

class SearchEvent extends SearchPlacesEvent {
  final String query;
  final String sessionToken;
  final String mapboxToken;
  final int limit;

  SearchEvent({
    required this.query,
    required this.sessionToken,
    required this.mapboxToken,
    required this.limit,
  });
}

class ClearSearchEvent extends SearchPlacesEvent {}
