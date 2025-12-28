import 'package:equatable/equatable.dart';

class BirthPlaceEntity extends Equatable {
  final String? nameOfPlace;
  final double? latitude;
  final double? longitude;
  final String? localTimezone;

  const BirthPlaceEntity({
    this.nameOfPlace,
    this.latitude,
    this.longitude,
    this.localTimezone,
  });

  @override
  List<Object?> get props => [nameOfPlace, latitude, longitude, localTimezone];
}
