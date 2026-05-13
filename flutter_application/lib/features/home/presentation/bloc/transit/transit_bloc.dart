import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/home/domain/usecases/get_transit_use_case.dart';

import 'transit_event.dart';
import 'transit_state.dart';

class TransitBloc extends Bloc<TransitEvent, TransitState> {
  final GetTransitUseCase getTransitUseCase;

  TransitBloc({required this.getTransitUseCase}) : super(const TransitState()) {
    on<GetTransitEvent>(_getTransitEvent);
  }

  Future<void> _getTransitEvent(
    GetTransitEvent event,
    Emitter<TransitState> emit,
  ) async {
    emit(state.copyWith(status: TransitStateStatus.loading));
    await Future.delayed(const Duration(seconds: 5));
    try {
      final result = await getTransitUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: TransitStateStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (data) => emit(
          state.copyWith(
            status: TransitStateStatus.success,
            transitEntity: data,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: TransitStateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
