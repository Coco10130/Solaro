import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecase/login_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecase/logout_use_case.dart';
import 'package:flutter_application/features/auth/domain/usecase/register_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;

  AuthBloc({
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.loginUseCase,
  }) : super(AuthState(status: AuthStateStatus.initial)) {
    on<ShowDataEvent>(_showData);
    on<RegisterEvent>(_registerEvent);
    on<LoginEvent>(_loginEvent);
    on<LogoutEvent>(_logoutEvent);
  }

  Future<void> _loginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await loginUseCase.call();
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

  Future<void> _logoutEvent(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await logoutUseCase.call();
    await Future.delayed(const Duration(milliseconds: 900));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(status: AuthStateStatus.unauthenticated)),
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
