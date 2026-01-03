import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/domain/entity/person_entity.dart';

class CheckCompatibilityEntity extends Equatable {
  final PersonEntity personA;
  final PersonEntity personB;
  final String personAImage;
  final String personBImage;

  const CheckCompatibilityEntity({
    required this.personA,
    required this.personB,
    required this.personAImage,
    required this.personBImage,
  });

  @override
  List<Object?> get props => [personA, personB, personAImage, personBImage];
}
