import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/birth_place_entity.dart';

class UserDetailsEntity extends Equatable {
  final String? userId;
  final String? birthDate;
  final String? gender;
  final String? relationshipStatus;
  final BirthPlaceEntity? birthPlace;
  final String? contactNumber;
  final String? zodiacSign;

  const UserDetailsEntity({
    this.userId,
    this.birthDate,
    this.gender,
    this.relationshipStatus,
    this.birthPlace,
    this.contactNumber,
    this.zodiacSign,
  });

  @override
  List<Object?> get props => [
    userId,
    birthDate,
    gender,
    relationshipStatus,
    birthPlace,
    contactNumber,
    zodiacSign,
  ];

  
}
