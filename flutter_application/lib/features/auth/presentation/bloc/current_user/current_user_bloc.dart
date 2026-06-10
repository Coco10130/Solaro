import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecases/get_current_user_use_case.dart';

import 'current_user_event.dart';
import 'current_user_state.dart';

class CurrentUserBloc extends Bloc<CurrentUserEvent, CurrentUserState> {
  final GetCurrentUserUseCase getCurrentUserUseCase;

  CurrentUserBloc({required this.getCurrentUserUseCase})
    : super(const CurrentUserState()) {
    on<GetCurrentUserEvent>(_getCurrentUserEvent);
  }

  Future<void> _getCurrentUserEvent(
    GetCurrentUserEvent event,
    Emitter<CurrentUserState> emit,
  ) async {
    emit(state.copyWith(status: CurrentUserStateStatus.loading));
    final result = await getCurrentUserUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: CurrentUserStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (userEntity) {
        emit(
          state.copyWith(
            status: CurrentUserStateStatus.success,
            userEntity: userEntity,
          ),
        );
      },
    );
  }
}
