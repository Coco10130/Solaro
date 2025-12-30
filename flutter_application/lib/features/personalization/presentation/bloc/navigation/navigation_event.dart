import 'package:equatable/equatable.dart';

abstract class NavigationEvent extends Equatable {
  const NavigationEvent();

  @override
  List<Object?> get props => [];
}

class NextPageRequestedEvent extends NavigationEvent {}

class PreviousPageRequestedEvent extends NavigationEvent {}

class GoalToggledEvent extends NavigationEvent {
  final String goalText;

  const GoalToggledEvent(this.goalText);

  @override
  List<Object?> get props => [goalText];
}

class DateOfBirthEvent extends NavigationEvent {
  final String dateOfBirth;

  const DateOfBirthEvent({required this.dateOfBirth});

  @override
  List<Object?> get props => [dateOfBirth];
}

class TimeOfBirthEvent extends NavigationEvent {
  final String timeOfBirth;

  const TimeOfBirthEvent({required this.timeOfBirth});

  @override
  List<Object?> get props => [timeOfBirth];
}

class PlaceOfBirthEvent extends NavigationEvent {
  final String placeOfBirth;
  final double longitude;
  final double latitude;
  final String timezone;

  const PlaceOfBirthEvent({
    required this.placeOfBirth,
    required this.latitude,
    required this.longitude,
    required this.timezone,
  });

  @override
  List<Object?> get props => [placeOfBirth, latitude, longitude];
}

class UsernameEvent extends NavigationEvent {
  final String username;

  const UsernameEvent({required this.username});

  @override
  List<Object?> get props => [username];
}

class SelectGenderEvent extends NavigationEvent {
  final String genderText;

  const SelectGenderEvent(this.genderText);

  @override
  List<Object?> get props => [genderText];
}

class SelectRelationshipStatusEvent extends NavigationEvent {
  final String relationshipStatusText;

  const SelectRelationshipStatusEvent(this.relationshipStatusText);

  @override
  List<Object?> get props => [relationshipStatusText];
}

class SelectInterestEvent extends NavigationEvent {
  final String selectInterest;

  const SelectInterestEvent(this.selectInterest);

  @override
  List<Object?> get props => [selectInterest];
}

class ShowDataEvent extends NavigationEvent {}
