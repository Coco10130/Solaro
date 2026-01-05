part of 'personalization_bloc.dart';

abstract class PersonalizationEvent extends Equatable {
  const PersonalizationEvent();

  @override
  List<Object?> get props => [];
}

class NextPageRequestedEvent extends PersonalizationEvent {}

class PreviousPageRequestedEvent extends PersonalizationEvent {}

class GoToPageRequested extends PersonalizationEvent {
  final int pageIndex;

  const GoToPageRequested(this.pageIndex);

  @override
  List<Object?> get props => [pageIndex];
}

class GoalToggledEvent extends PersonalizationEvent {
  final String goalText;

  const GoalToggledEvent(this.goalText);

  @override
  List<Object?> get props => [goalText];
}

class DateOfBirthEvent extends PersonalizationEvent {
  final String dateOfBirth;

  const DateOfBirthEvent({required this.dateOfBirth});

  @override
  List<Object?> get props => [dateOfBirth];
}

class TimeOfBirthEvent extends PersonalizationEvent {
  final String timeOfBirth;

  const TimeOfBirthEvent({required this.timeOfBirth});

  @override
  List<Object?> get props => [timeOfBirth];
}

class PlaceOfBirthEvent extends PersonalizationEvent {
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

class UsernameEvent extends PersonalizationEvent {
  final String username;

  const UsernameEvent({required this.username});

  @override
  List<Object?> get props => [username];
}

class SelectGenderEvent extends PersonalizationEvent {
  final String genderText;

  const SelectGenderEvent(this.genderText);

  @override
  List<Object?> get props => [genderText];
}

class SelectRelationshipStatusEvent extends PersonalizationEvent {
  final String relationshipStatusText;

  const SelectRelationshipStatusEvent(this.relationshipStatusText);

  @override
  List<Object?> get props => [relationshipStatusText];
}

class SelectInterestEvent extends PersonalizationEvent {
  final String selectInterest;

  const SelectInterestEvent(this.selectInterest);

  @override
  List<Object?> get props => [selectInterest];
}

class GoogleRegisterEvent extends PersonalizationEvent {}

class ShowDataEvent extends PersonalizationEvent {}

class CreateAccountEvent extends PersonalizationEvent {
  final CreateAccountRequestEntity data;

  const CreateAccountEvent({required this.data});
}
