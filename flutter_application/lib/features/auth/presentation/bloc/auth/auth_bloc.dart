import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecase/register_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase registerUseCase;

  AuthBloc({required this.registerUseCase})
    : super(AuthState(status: AuthStateStatus.initial)) {
    on<ShowDataEvent>(_showData);
    on<RegisterEvent>(_registerEvent);
  }

  Future<void> _registerEvent(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await registerUseCase.call();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (token) {
        emit(
          state.copyWith(status: AuthStateStatus.authenticated, token: token),
        );
      },
    );
  }

  Future<void> _showData(ShowDataEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    try {
      log('The user data: ');
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
