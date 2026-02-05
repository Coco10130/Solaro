abstract class MatchDetailsEvent {}

class MatchPersonEvent extends MatchDetailsEvent {}

class PictureEvent extends MatchDetailsEvent {
  final String picture;

  PictureEvent({required this.picture});
}

class SelectRelationshipTypeEvent extends MatchDetailsEvent {
  final String relationshipType;

  SelectRelationshipTypeEvent({required this.relationshipType});
}

class NameEvent extends MatchDetailsEvent {
  final String name;

  NameEvent({required this.name});
}

class BirthDateEvent extends MatchDetailsEvent {
  final String birthDate;

  BirthDateEvent({required this.birthDate});
}

class BirthTimeEvent extends MatchDetailsEvent {
  final String birthTime;

  BirthTimeEvent({required this.birthTime});
}

class BirthPlaceEvent extends MatchDetailsEvent {
  final String birthPlace;
  final double lon;
  final double lat;

  BirthPlaceEvent({
    required this.birthPlace,
    required this.lon,
    required this.lat,
  });
}

class ShowDataEvent extends MatchDetailsEvent {}
