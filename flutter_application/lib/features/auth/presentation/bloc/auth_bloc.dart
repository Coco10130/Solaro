import 'package:flutter_application/features/auth/domain/usecases/auth_login_use_cases.dart';
import 'package:flutter_application/features/auth/domain/usecases/auth_register_use_cases.dart';
import 'package:flutter_application/features/auth/domain/usecases/logout_use_case.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthLoginUseCases authLoginUseCases;
  final AuthRegisterUseCases authRegisterUseCases;
  final LogoutUseCase logoutUseCase;
  AuthBloc({
    required this.authLoginUseCases,
    required this.authRegisterUseCases,
    required this.logoutUseCase,
  }) : super(AuthState.initial()) {
    on<AuthGoogleLoginEvent>(_authGoogleLoginEvent);
    on<AuthGoogleRegisterEvent>(_authGoogleRegisterEvent);
    on<AuthLogoutUserEvent>(_authLogoutUserEvent);
  }

  Future<void> _authGoogleLoginEvent(
    AuthGoogleLoginEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final result = await authLoginUseCases.googleLogin();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (token) => emit(
          state.copyWith(status: AuthStatus.success, authResponse: token),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _authGoogleRegisterEvent(
    AuthGoogleRegisterEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final result = await authRegisterUseCases.googleRegister();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (token) => emit(
          state.copyWith(status: AuthStatus.success, authResponse: token),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _authLogoutUserEvent(
    AuthLogoutUserEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final result = await logoutUseCase.logout();
      await Future.delayed(const Duration(milliseconds: 900));
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (token) => emit(state.copyWith(status: AuthStatus.success)),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
