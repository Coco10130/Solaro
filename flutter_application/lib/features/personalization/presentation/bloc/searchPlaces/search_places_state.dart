import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

enum SearchPlacesStateStatus { initial, loading, success, failed }

class SearchPlacesState extends Equatable {
  final SearchPlacesStateStatus status;
  final List<MapboxPlacesEntity>? mapboxPlacesEntity;
  final String? errorMessage;

  const SearchPlacesState._({
    required this.status,
    this.mapboxPlacesEntity,
    this.errorMessage,
  });

  factory SearchPlacesState.initial() =>
      const SearchPlacesState._(status: SearchPlacesStateStatus.initial);

  SearchPlacesState copyWith({
    SearchPlacesStateStatus? status,
    List<MapboxPlacesEntity>? mapboxPlacesEntity,
    String? errorMessage,
  }) {
    return SearchPlacesState._(
      status: status ?? this.status,
      mapboxPlacesEntity: mapboxPlacesEntity ?? this.mapboxPlacesEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, mapboxPlacesEntity, errorMessage];
}
