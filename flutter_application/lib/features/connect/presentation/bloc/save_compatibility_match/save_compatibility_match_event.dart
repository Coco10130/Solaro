abstract class SaveCompatibilityMatchEvent {}

class SaveCompatibilityEvent extends SaveCompatibilityMatchEvent {
  final String cachedResultId;

  SaveCompatibilityEvent({required this.cachedResultId});
}
