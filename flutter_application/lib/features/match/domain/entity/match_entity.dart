import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/domain/entity/partner_details_entity.dart';

class MatchEntity extends Equatable {
  final PartnerDetailsEntity personB;
  final String relationshipType;
  final String personBImage;

  const MatchEntity({
    required this.personB,
    required this.relationshipType,
    required this.personBImage,
  });

  MatchEntity copyWith({
    PartnerDetailsEntity? personB,
    String? relationshipType,
    String? personBImage,
  }) {
    return MatchEntity(
      personB: personB ?? this.personB,
      relationshipType: relationshipType ?? this.relationshipType,
      personBImage: personBImage ?? this.personBImage,
    );
  }

  @override
  List<Object?> get props => [personB, relationshipType, personBImage];
}
