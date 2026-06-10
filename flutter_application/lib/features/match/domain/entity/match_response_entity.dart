import 'package:equatable/equatable.dart';

import 'compatibility_data_entity.dart';

class MatchResponseEntity extends Equatable {
  final String id;
  final CompatibilityDataEntity compatibilityData;
  final PersonEntity personA;
  final PersonEntity personB;

  const MatchResponseEntity({
    required this.id,
    required this.compatibilityData,
    required this.personA,
    required this.personB,
  });

  @override
  List<Object?> get props => [id, compatibilityData, personA, personB];
}

class PersonEntity extends Equatable {
  final String name;
  final String image;

  const PersonEntity({required this.name, required this.image});

  @override
  List<Object?> get props => [name, image];
}
