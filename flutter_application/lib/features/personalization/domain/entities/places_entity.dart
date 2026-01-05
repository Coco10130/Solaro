import 'package:equatable/equatable.dart';

class PlacesEntity extends Equatable {
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String timezone;

  const PlacesEntity({
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.timezone,
  });

  @override
  List<Object?> get props => [name, address, latitude, longitude];
}
