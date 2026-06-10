abstract class PersonalizationEvent {}

class ShowUserData extends PersonalizationEvent {}

class UpdateUsernameEvent extends PersonalizationEvent {
  final String username;

  UpdateUsernameEvent({required this.username});
}

class UpdateDateOfBirthEvent extends PersonalizationEvent {
  final String dateOfBirth;

  UpdateDateOfBirthEvent({required this.dateOfBirth});
}

class UpdateTimeOfBirthEvent extends PersonalizationEvent {
  final String timeOfBirth;

  UpdateTimeOfBirthEvent({required this.timeOfBirth});
}

class UpdatePlaceOfBirthEvent extends PersonalizationEvent {
  final String placeOfBirth;
  final double lon;
  final double lat;

  UpdatePlaceOfBirthEvent({
    required this.placeOfBirth,
    required this.lon,
    required this.lat,
  });
}

class UpdateGenderEvent extends PersonalizationEvent {
  final String gender;

  UpdateGenderEvent({required this.gender});
}

class UpdateGoalsEvent extends PersonalizationEvent {
  final String goals;

  UpdateGoalsEvent({required this.goals});
}

class UpdateInterestsEvent extends PersonalizationEvent {
  final String interests;

  UpdateInterestsEvent({required this.interests});
}
