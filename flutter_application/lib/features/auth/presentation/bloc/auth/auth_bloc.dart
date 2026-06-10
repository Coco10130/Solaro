import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecases/apple_register_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth/auth_state.dart';

import '../../../domain/usecases/get_current_user_use_case.dart';
import '../../../domain/usecases/google_login_use_case.dart';
import '../../../domain/usecases/logout_use_case.dart';
import '../../../domain/usecases/google_register_use_case.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GoogleRegisterUseCase registerUseCase;
  final GoogleLoginUseCase loginUseCase;
  final AppleRegisterUseCase appleRegisterUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  AuthBloc({
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.loginUseCase,
    required this.getCurrentUserUseCase,
    required this.appleRegisterUseCase,
  }) : super(AuthState(status: AuthStateStatus.initial)) {
    on<RegisterEvent>(_registerEvent);
    on<LoginEvent>(_loginEvent);
    on<LogoutEvent>(_logoutEvent);
    on<AppleRegisterEvent>(_appleRegisterEvent);
  }

  Future<void> _loginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await loginUseCase.call();

    if (result.isLeft()) {
      final failure = result.fold((f) => f, (_) => null)!;
      emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: failure.message,
        ),
      );
      return;
    }

    final token = result.fold((_) => null, (t) => t)!;
    final userResult = await getCurrentUserUseCase();
    userResult.fold(
      (_) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: false,
        ),
      ),
      (user) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: user.userDetails != null,
        ),
      ),
    );
  }

  Future<void> _registerEvent(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await registerUseCase.call();

    if (result.isLeft()) {
      final failure = result.fold((f) => f, (_) => null)!;
      emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: failure.message,
        ),
      );
      return;
    }

    final token = result.fold((_) => null, (t) => t)!;
    final userResult = await getCurrentUserUseCase();
    userResult.fold(
      (_) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: false,
        ),
      ),
      (user) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: user.userDetails != null,
        ),
      ),
    );
  }

  Future<void> _appleRegisterEvent(
    AppleRegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStateStatus.loading));
    final result = await appleRegisterUseCase.call();

    if (result.isLeft()) {
      final failure = result.fold((f) => f, (_) => null)!;
      emit(
        state.copyWith(
          status: AuthStateStatus.error,
          errorMessage: failure.message,
        ),
      );
      return;
    }

    final token = result.fold((_) => null, (t) => t)!;
    final userResult = await getCurrentUserUseCase();
    userResult.fold(
      (_) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: false,
        ),
      ),
      (user) => emit(
        state.copyWith(
          status: AuthStateStatus.authenticated,
          token: token,
          hasUserDetails: user.userDetails != null,
        ),
      ),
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
}
