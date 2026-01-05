import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/entities/places_entity.dart';

enum SearchPlacesStateStatus { initial, loading, success, failed }

class SearchPlacesState extends Equatable {
  final SearchPlacesStateStatus status;
  final List<PlacesEntity>? placesEntity;
  final String? errorMessage;

  const SearchPlacesState._({
    required this.status,
    this.placesEntity,
    this.errorMessage,
  });

  factory SearchPlacesState.initial() =>
      const SearchPlacesState._(status: SearchPlacesStateStatus.initial);

  SearchPlacesState copyWith({
    SearchPlacesStateStatus? status,
    List<PlacesEntity>? placesEntity,
    String? errorMessage,
  }) {
    return SearchPlacesState._(
      status: status ?? this.status,
      placesEntity: placesEntity ?? this.placesEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, placesEntity, errorMessage];
}
