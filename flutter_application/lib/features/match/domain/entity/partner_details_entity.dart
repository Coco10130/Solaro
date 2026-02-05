import 'package:equatable/equatable.dart';

class PartnerDetailsEntity extends Equatable {
  final String? name;
  final String? birthDate;
  final String? birthTime;
  final String? birthPlace;
  final double? lon;
  final double? lat;
  final String? timezone;

  const PartnerDetailsEntity({
    this.name,
    this.birthDate,
    this.birthTime,
    this.birthPlace,
    this.lon,
    this.lat,
    this.timezone,
  });

  PartnerDetailsEntity copyWith({
    String? name,
    String? birthDate,
    String? birthTime,
    String? birthPlace,
    double? lon,
    double? lat,
    String? timezone,
  }) {
    return PartnerDetailsEntity(
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      birthTime: birthTime ?? this.birthTime,
      birthPlace: birthPlace ?? this.birthPlace,
      lon: lon ?? this.lon,
      lat: lat ?? this.lat,
      timezone: timezone ?? this.timezone,
    );
  }

  @override
  List<Object?> get props => [
    name,
    birthDate,
    birthTime,
    birthPlace,
    lon,
    lat,
    timezone,
  ];
}
