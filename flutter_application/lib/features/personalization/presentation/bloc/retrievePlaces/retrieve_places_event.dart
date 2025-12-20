abstract class RetrievePlacesEvent {}

class RetrieveEvent extends RetrievePlacesEvent {
  final String mapboxId;
  final String sessionToken;
  final String mapboxToken;

  RetrieveEvent({
    required this.mapboxId,
    required this.sessionToken,
    required this.mapboxToken,
  });
}
