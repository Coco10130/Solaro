abstract class PlaceEvent {}

class SearchEvent extends PlaceEvent {
  final String query;

  SearchEvent({required this.query});
}

class ClearSearchEvent extends PlaceEvent {}