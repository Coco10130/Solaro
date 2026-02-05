import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_state.dart';

class PartnerDetailsEntity extends Equatable {
  final String name;
  final String birthDate;
  final String? birthTime;
  final String birthPlace;
  final double? lon;
  final double? lat;

  const PartnerDetailsEntity({
    required this.name,
    required this.birthDate,
    this.birthTime,
    required this.birthPlace,
    this.lon,
    this.lat,
  });

  factory PartnerDetailsEntity.fromState(MatchDetailsState state) {
    return PartnerDetailsEntity(
      name: state.name ?? '',
      birthDate: state.birthDate ?? '',
      birthTime: state.birthTime,
      birthPlace: state.birthPlace ?? '',
      lon: state.lon,
      lat: state.lat,
    );
  }

  @override
  List<Object?> get props => [name, birthDate, birthTime, birthPlace, lon, lat];
}
