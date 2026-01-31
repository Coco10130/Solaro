import 'dart:developer';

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
      emit(
        state.copyWith(
          status: CreateUserDetailsStateStatus.loading,
          progress: 0.0,
        ),
      );

      emit(state.copyWith(progress: 0.2));
      await Future.delayed(const Duration(milliseconds: 500));

      emit(state.copyWith(progress: 0.4));
      await Future.delayed(const Duration(milliseconds: 500));

      emit(state.copyWith(progress: 0.6));
      await Future.delayed(const Duration(milliseconds: 500));

      emit(state.copyWith(progress: 0.75));

      log("User Details Event: ${event.userDetails}");

      final result = await personalizationUseCase.call(
        params: event.userDetails,
      );

      await result.fold(
        (failure) async {
          emit(
            state.copyWith(
              status: CreateUserDetailsStateStatus.failure,
              errorMessage: failure.message,
            ),
          );
        },
        (_) async {
          emit(state.copyWith(progress: 0.8));
          await Future.delayed(const Duration(milliseconds: 500));

          emit(state.copyWith(progress: 0.95));
          await Future.delayed(const Duration(milliseconds: 300));

          emit(
            state.copyWith(
              status: CreateUserDetailsStateStatus.success,
              progress: 1.0,
            ),
          );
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
