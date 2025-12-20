import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

enum RetrievePlacesStateStatus { initial, loading, success, failed }

class RetrievePlacesState extends Equatable {
  final RetrievePlacesStateStatus status;
  final MapboxPlacesEntity? mapboxPlacesEntity;
  final String? errorMessage;

  const RetrievePlacesState._({
    required this.status,
    this.mapboxPlacesEntity,
    this.errorMessage,
  });

  factory RetrievePlacesState.initial() =>
      const RetrievePlacesState._(status: RetrievePlacesStateStatus.initial);

  RetrievePlacesState copyWith({
    RetrievePlacesStateStatus? status,
    MapboxPlacesEntity? mapboxPlacesEntity,
    String? errorMessage,
  }) {
    return RetrievePlacesState._(
      status: status ?? this.status,
      mapboxPlacesEntity: mapboxPlacesEntity ?? this.mapboxPlacesEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, mapboxPlacesEntity, errorMessage];
}
