import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/personalization/domain/usecases/search_places_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_state.dart';
import 'package:stream_transform/stream_transform.dart';

class SearchPlacesBloc extends Bloc<SearchPlacesEvent, SearchPlacesState> {
  final SearchPlacesUsecases searchPlacesUsecases;
  SearchPlacesBloc({required this.searchPlacesUsecases})
    : super(SearchPlacesState.initial()) {
    on<SearchEvent>(
      _searchEvent,
      transformer: debounce(const Duration(milliseconds: 500)),
    );
    on<ClearSearchEvent>(_clearSearchEvent);
  }

  Future<void> _searchEvent(SearchEvent event, Emitter emit) async {
    emit(state.copyWith(status: SearchPlacesStateStatus.loading));

    final result = await searchPlacesUsecases.searchPlaces(query: event.query);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: SearchPlacesStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (places) => emit(
        state.copyWith(
          status: SearchPlacesStateStatus.success,
          placesEntity: places,
        ),
      ),
    );
  }

  void _clearSearchEvent(ClearSearchEvent event, Emitter emit) {
    emit(
      state.copyWith(status: SearchPlacesStateStatus.initial, placesEntity: []),
    );
  }
}

EventTransformer<E> debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}
