import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/ask_the_stars/domain/usecase/get_history_use_case.dart';

import 'get_history_event.dart';
import 'get_history_state.dart';

class GetHistoryBloc extends Bloc<GetHistoryEvent, GetHistoryState> {
  final GetHistoryUseCase getHistoryUseCase;

  GetHistoryBloc({required this.getHistoryUseCase})
    : super(const GetHistoryState(status: GetHistoryStateStatus.initial)) {
    on<GetHistory>(_getHistory);
  }

  FutureOr<void> _getHistory(
    GetHistory event,
    Emitter<GetHistoryState> emit,
  ) async {
    emit(state.copyWith(status: GetHistoryStateStatus.loading));
    try {
      final result = await getHistoryUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: GetHistoryStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (entity) => emit(
          state.copyWith(status: GetHistoryStateStatus.success, entity: entity),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: GetHistoryStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
