import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/data/model/places_model.dart';

enum SearchPlacesStateStatus { initial, loading, success, failed }

class SearchPlacesState extends Equatable {
  final SearchPlacesStateStatus status;
  final List<PlacesModel>? placesEntity;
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
    List<PlacesModel>? placesEntity,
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
