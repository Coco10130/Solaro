import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';
import 'package:flutter_application/features/auth/domain/usecases/login_user_use_case.dart';

import 'login_user_event.dart';
import 'login_user_state.dart';

class LoginUserBloc extends Bloc<LoginUserEvent, LoginUserState> {
  final LoginUserUseCase loginUserUseCase;

  LoginUserBloc({required this.loginUserUseCase})
    : super(const LoginUserState(status: LoginUserStateStatus.initial)) {
    on<LoginUser>(_loginUser);
    on<LoginUserEmailChanged>(_loginUserEmailChanged);
    on<LoginUserPasswordChanged>(_loginUserPasswordChanged);
  }

  FutureOr<void> _loginUser(
    LoginUser event,
    Emitter<LoginUserState> emit,
  ) async {
    if (state.emailError != null || state.passwordError != null) {
      return;
    }

    // Empty fields safety
    if (state.email == null || state.password == null) {
      return;
    }

    emit(state.copyWith(status: LoginUserStateStatus.loading));

    try {
      final result = await loginUserUseCase(
        params: LoginUserEntity(email: state.email!, password: state.password!),
      );

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: LoginUserStateStatus.failure,
              errorMessage: failure.toString(),
            ),
          );
        },
        (token) {
          emit(
            state.copyWith(status: LoginUserStateStatus.success, token: token),
          );
        },
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: LoginUserStateStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _loginUserEmailChanged(
    LoginUserEmailChanged event,
    Emitter<LoginUserState> emit,
  ) {
    String? emailError;

    if (event.email.trim().isEmpty) {
      emailError = 'Email is required';
    } else {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

      if (!emailRegex.hasMatch(event.email)) {
        emailError = 'Invalid email address';
      }
    }

    emit(
      state.copyWith(
        status: LoginUserStateStatus.initial,
        email: event.email,
        emailError: emailError,
      ),
    );
  }

  void _loginUserPasswordChanged(
    LoginUserPasswordChanged event,
    Emitter<LoginUserState> emit,
  ) {
    String? passwordError;

    if (event.password.isEmpty) {
      passwordError = 'Password is required';
    } else if (event.password.length < 8) {
      passwordError = 'Password must be at least 8 characters';
    }

    emit(
      state.copyWith(
        status: LoginUserStateStatus.initial,
        password: event.password,
        passwordError: passwordError,
      ),
    );
  }
}
