import 'package:equatable/equatable.dart';

enum MatchDetailsStateStatus { initial, loading, success, failure }

class MatchDetailsState extends Equatable {
  final MatchDetailsStateStatus status;
  final String? errorMessage;
  final String? relationshipType;
  final String? name;
  final String? birthDate;
  final String? birthTime;
  final String? birthPlace;
  final double? lon;
  final double? lat;

  const MatchDetailsState({
    this.status = MatchDetailsStateStatus.initial,
    this.errorMessage,
    this.relationshipType,
    this.name,
    this.birthDate,
    this.birthTime,
    this.birthPlace,
    this.lon,
    this.lat,
  });

  MatchDetailsState copyWith({
    MatchDetailsStateStatus? status,
    String? errorMessage,
    String? relationshipType,
    String? name,
    String? birthDate,
    String? birthTime,
    String? birthPlace,
    double? lon,
    double? lat,
  }) {
    return MatchDetailsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      relationshipType: relationshipType ?? this.relationshipType,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      birthTime: birthTime ?? this.birthTime,
      birthPlace: birthPlace ?? this.birthPlace,
      lon: lon ?? this.lon,
      lat: lat ?? this.lat,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    relationshipType,
    name,
    birthDate,
    birthTime,
    birthPlace,
  ];
}
