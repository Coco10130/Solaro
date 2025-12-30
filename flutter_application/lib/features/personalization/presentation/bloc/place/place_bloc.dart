import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/personalization/domain/usecase/place_use_case.dart';
import 'package:stream_transform/stream_transform.dart';

import 'place_event.dart';
import 'place_state.dart';

class PlaceBloc extends Bloc<PlaceEvent, PlaceState> {
  final PlaceUseCase placeUseCase;
  PlaceBloc({required this.placeUseCase}) : super(PlaceState.initial()) {
    on<SearchEvent>(
      _searchEvent,
      transformer: debounce(const Duration(milliseconds: 500)),
    );
    on<ClearSearchEvent>(_clearSearchEvent);
  }

  Future<void> _searchEvent(SearchEvent event, Emitter emit) async {
    emit(state.copyWith(status: PlaceStateStatus.loading));

    final result = await placeUseCase.call(params: event.query);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: PlaceStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (places) => emit(
        state.copyWith(status: PlaceStateStatus.success, placesEntity: places),
      ),
    );
  }

  void _clearSearchEvent(ClearSearchEvent event, Emitter emit) {
    emit(state.copyWith(status: PlaceStateStatus.initial, placesEntity: []));
  }
}

EventTransformer<E> debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}
