import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/personalization/domain/usecases/search_places_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/searchPlaces/search_places_state.dart';

class SearchPlacesBloc extends Bloc<SearchPlacesEvent, SearchPlacesState> {
  final SearchPlacesUsecases searchPlacesUsecases;
  SearchPlacesBloc({required this.searchPlacesUsecases})
    : super(SearchPlacesState.initial()) {
    on<SearchEvent>(_searchEvent);
    on<ClearSearchEvent>(_clearSearchEvent);
  }

  // Future<void> _searchEvent(SearchEvent event, Emitter emit) async {
  //   emit(state.copyWith(status: SearchPlacesStateStatus.loading));
  //   try {
  //     final result = await searchPlacesUsecases.searchPlaces(
  //       query: event.query,
  //       sessionToken: event.sessionToken,
  //       mapboxToken: event.mapboxToken,
  //       limit: event.limit,
  //     );
  //     result.fold(
  //       (failure) => emit(
  //         state.copyWith(
  //           status: SearchPlacesStateStatus.failed,
  //           errorMessage: failure.message,
  //         ),
  //       ),
  //       (mapboxPLacesEntity) => emit(
  //         state.copyWith(
  //           status: SearchPlacesStateStatus.success,
  //           mapboxPlacesEntity: mapboxPLacesEntity,
  //         ),
  //       ),
  //     );
  //   } catch (e) {
  //     emit(
  //       state.copyWith(
  //         status: SearchPlacesStateStatus.failed,
  //         errorMessage: e.toString(),
  //       ),
  //     );
  //   }
  // }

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
          mapboxPlacesEntity: places,
        ),
      ),
    );
  }

  void _clearSearchEvent(ClearSearchEvent event, Emitter emit) {
    emit(
      state.copyWith(
        status: SearchPlacesStateStatus.initial,
        mapboxPlacesEntity: [],
      ),
    );
  }
}
