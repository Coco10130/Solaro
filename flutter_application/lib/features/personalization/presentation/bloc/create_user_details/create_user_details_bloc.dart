import 'package:flutter_application/features/personalization/domain/usecase/personalization_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'create_user_details_event.dart';
import 'create_user_details_state.dart';

class CreateUserDetailsBloc
    extends Bloc<CreateUserDetailsEvent, CreateUserDetailsState> {
  final PersonalizationUseCase personalizationUseCase;
  CreateUserDetailsBloc({required this.personalizationUseCase})
    : super(
        const CreateUserDetailsState(
          status: CreateUserDetailsStateStatus.initial,
        ),
      ) {
    on<ShowUserDataEvent>(_showUserDataEvent);
  }

  Future<void> _showUserDataEvent(
    ShowUserDataEvent event,
    Emitter<CreateUserDetailsState> emit,
  ) async {
    try {
      emit(state.copyWith(status: CreateUserDetailsStateStatus.loading));
      final result = await personalizationUseCase.call(
        params: event.userDetails,
      );
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: CreateUserDetailsStateStatus.failure,
              errorMessage: failure.message,
            ),
          );
        },
        (_) {
          emit(state.copyWith(status: CreateUserDetailsStateStatus.success));
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CreateUserDetailsStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
