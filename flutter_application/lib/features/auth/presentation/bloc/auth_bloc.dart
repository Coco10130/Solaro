import 'package:flutter_application/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_application/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUseCases authUseCases;
  AuthBloc({required this.authUseCases}) : super(AuthState.initial()) {
    on<AuthGoogleLoginEvent>(_authGoogleLoginEvent);
  }

  Future<void> _authGoogleLoginEvent(
    AuthGoogleLoginEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final result = await authUseCases.googleLogin();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: AuthStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (token) =>
            emit(state.copyWith(status: AuthStatus.success, token: token)),
      );
    } catch (e) {
      emit(
        state.copyWith(status: AuthStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
