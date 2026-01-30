import 'package:equatable/equatable.dart';

class UserDetails extends Equatable {
  final String username;
  final String dateOfBirth;
  final String timeOfBirth;
  final String placeOfBirth;
  final String gender;

  const UserDetails({
    required this.username,
    required this.dateOfBirth,
    required this.timeOfBirth,
    required this.placeOfBirth,
    required this.gender,
  });

  @override
  List<Object?> get props => [
    username,
    dateOfBirth,
    timeOfBirth,
    placeOfBirth,
    gender,
  ];
}
