import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';

enum PlaceStateStatus { initial, loading, success, failed }

class PlaceState extends Equatable {
  final PlaceStateStatus status;
  final List<PlaceEntity>? placesEntity;
  final String? errorMessage;

  const PlaceState._({
    required this.status,
    this.placesEntity,
    this.errorMessage,
  });

  factory PlaceState.initial() =>
      const PlaceState._(status: PlaceStateStatus.initial);

  PlaceState copyWith({
    PlaceStateStatus? status,
    List<PlaceEntity>? placesEntity,
    String? errorMessage,
  }) {
    return PlaceState._(
      status: status ?? this.status,
      placesEntity: placesEntity ?? this.placesEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, placesEntity, errorMessage];
}
