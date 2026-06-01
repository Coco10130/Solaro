abstract class NatalPlanetDetailsEvent {}

class GetNatalPlanetDetails extends NatalPlanetDetailsEvent {
  final String planet;

  GetNatalPlanetDetails({required this.planet});
}
