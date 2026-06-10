import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_ascendant_use_case.dart';

import 'ascendant_event.dart';
import 'ascendant_state.dart';

class AscendantBloc extends Bloc<AscendantEvent, AscendantState> {
  final GetAscendantUseCase getAscendantUseCase;

  AscendantBloc({required this.getAscendantUseCase})
    : super(const AscendantState()) {
    on<GetAscendantEvent>(_getAscendantEvent);
  }

  Future<void> _getAscendantEvent(
    GetAscendantEvent event,
    Emitter<AscendantState> emit,
  ) async {
    emit(state.copyWith(status: AscendantStateStatus.loading));
    final result = await getAscendantUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AscendantStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (ascendantResponseEntity) {
        emit(
          state.copyWith(
            status: AscendantStateStatus.success,
            ascendantResponseEntity: ascendantResponseEntity,
          ),
        );
      },
    );
  }
}
