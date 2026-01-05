import 'package:equatable/equatable.dart';

abstract class ConnectNavigationEvent extends Equatable {
  const ConnectNavigationEvent();

  @override
  List<Object?> get props => [];
}

class NextPageRequestedEvent extends ConnectNavigationEvent {}

class PreviousPageRequestedEvent extends ConnectNavigationEvent {}

class PictureEvent extends ConnectNavigationEvent {
  final String person;
  final String? picture;

  const PictureEvent({required this.picture, required this.person});

  @override
  List<Object?> get props => [person, picture];
}

class NameEvent extends ConnectNavigationEvent {
  final String person;
  final String name;

  const NameEvent({required this.name, required this.person});

  @override
  List<Object?> get props => [person, name];
}

class DateOfBirthEvent extends ConnectNavigationEvent {
  final String person;
  final String dateOfBirth;

  const DateOfBirthEvent({required this.dateOfBirth, required this.person});

  @override
  List<Object?> get props => [person, dateOfBirth];
}

class TimeOfBirthEvent extends ConnectNavigationEvent {
  final String person;
  final String timeOfBirth;

  const TimeOfBirthEvent({required this.timeOfBirth, required this.person});

  @override
  List<Object?> get props => [person, timeOfBirth];
}

class PlaceOfBirthEvent extends ConnectNavigationEvent {
  final String person;
  final String place;
  final double longitude;
  final double latitude;
  final String timezone;

  const PlaceOfBirthEvent({
    required this.place,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.person,
  });

  @override
  List<Object?> get props => [person, place, latitude, longitude, timezone];
}

class StartPersonBPhaseEvent extends ConnectNavigationEvent {}

class ResetDataEvent extends ConnectNavigationEvent {}
