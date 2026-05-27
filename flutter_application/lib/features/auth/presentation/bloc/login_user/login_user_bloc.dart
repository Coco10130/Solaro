import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';
import 'package:flutter_application/features/auth/domain/usecases/login_user_use_case.dart';

import '../../../domain/usecases/get_current_user_use_case.dart';
import 'login_user_event.dart';
import 'login_user_state.dart';

class LoginUserBloc extends Bloc<LoginUserEvent, LoginUserState> {
  final LoginUserUseCase loginUserUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  LoginUserBloc({
    required this.loginUserUseCase,
    required this.getCurrentUserUseCase,
  }) : super(const LoginUserState(status: LoginUserStateStatus.initial)) {
    on<LoginUser>(_loginUser);
    on<LoginUserEmailChanged>(_loginUserEmailChanged);
    on<LoginUserPasswordChanged>(_loginUserPasswordChanged);
  }

  FutureOr<void> _loginUser(
    LoginUser event,
    Emitter<LoginUserState> emit,
  ) async {
    if (state.emailError != null || state.passwordError != null) return;
    if (state.email == null || state.password == null) return;

    emit(state.copyWith(status: LoginUserStateStatus.loading));

    try {
      final result = await loginUserUseCase(
        params: LoginUserEntity(email: state.email!, password: state.password!),
      );

      if (result.isLeft()) {
        final failure = result.fold((f) => f, (_) => null)!;
        emit(
          state.copyWith(
            status: LoginUserStateStatus.failure,
            errorMessage: failure.toString(),
          ),
        );
        return;
      }

      final token = result.fold((_) => null, (t) => t)!;

      final userResult = await getCurrentUserUseCase();
      userResult.fold(
        (_) => emit(
          state.copyWith(
            status: LoginUserStateStatus.success,
            token: token,
            hasUserDetails: false,
          ),
        ),
        (user) => emit(
          state.copyWith(
            status: LoginUserStateStatus.success,
            token: token,
            hasUserDetails: user.userDetails != null,
          ),
        ),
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
