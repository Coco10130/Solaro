import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String fullName;
  final String? userName;
  final String email;
  final String? userImage;
  final UserDetailsEntity? userDetails;

  const UserEntity({
    required this.id,
    required this.fullName,
    this.userName,
    required this.email,
    this.userImage,
    required this.userDetails,
  });

  @override
  List<Object?> get props => [
    id,
    fullName,
    userName,
    email,
    userImage,
    userDetails,
  ];
}

class UserDetailsEntity extends Equatable {
  final String birthDate;
  final String gender;
  final String relationshipStatus;
  final BirthPlaceEntity birthPlace;
  final String zodiacSign;
  final String subscriptionTier;
  final String subscriptionStatus;

  const UserDetailsEntity({
    required this.birthDate,
    required this.gender,
    required this.relationshipStatus,
    required this.birthPlace,
    required this.zodiacSign,
    required this.subscriptionTier,
    required this.subscriptionStatus,
  });

  @override
  List<Object?> get props => [
    birthDate,
    gender,
    relationshipStatus,
    birthPlace,
    zodiacSign,
    subscriptionTier,
    subscriptionStatus,
  ];
}

class BirthPlaceEntity extends Equatable {
  final String name;
  final double lat;
  final double lon;
  final String timezone;

  const BirthPlaceEntity({
    required this.name,
    required this.lat,
    required this.lon,
    required this.timezone,
  });

  @override
  List<Object?> get props => [name, lat, lon, timezone];
}
