import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecase/get_current_user_data_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/get_current_user_data/get_current_user_data_state.dart';

import 'get_current_user_data_event.dart';

class GetCurrentUserDataBloc
    extends Bloc<GetCurrentUserDataEvent, GetCurrentUserDataState> {
  final GetCurrentUserDataUseCase getCurrentUserDataUseCase;

  GetCurrentUserDataBloc({required this.getCurrentUserDataUseCase})
    : super(
        GetCurrentUserDataState(status: GetCurrentUserDataStateStatus.initial),
      ) {
    on<GetCurrentUserEvent>(_getCurrentUserEvent);
  }

  Future<void> _getCurrentUserEvent(
    GetCurrentUserEvent event,
    Emitter<GetCurrentUserDataState> emit,
  ) async {
    emit(state.copyWith(status: GetCurrentUserDataStateStatus.loading));
    final result = await getCurrentUserDataUseCase.call();
    result.fold(
      (failure) => {
        emit(
          state.copyWith(
            status: GetCurrentUserDataStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
      },
      (data) => {
        emit(
          state.copyWith(
            status: GetCurrentUserDataStateStatus.success,
            user: data,
          ),
        ),
      },
    );
  }
}
