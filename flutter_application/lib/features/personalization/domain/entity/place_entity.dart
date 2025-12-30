import 'package:equatable/equatable.dart';

class PlaceEntity extends Equatable {
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final String timezone;

  const PlaceEntity({
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.timezone,
  });

  @override
  List<Object?> get props => [name, address, latitude, longitude];
}
