import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecases/get_auth_status_use_case.dart';

import 'auth_redirect_event.dart';
import 'auth_redirect_state.dart';

class AuthRedirectBloc extends Bloc<AuthRedirectEvent, AuthRedirectState> {
  final GetAuthStatusUseCase getAuthStatusUseCase;

  AuthRedirectBloc({required this.getAuthStatusUseCase})
    : super(const AuthRedirectState()) {
    on<CheckAuthRedirectEvent>(_checkAuthRedirectEvent);
  }

  Future<void> _checkAuthRedirectEvent(
    CheckAuthRedirectEvent event,
    Emitter<AuthRedirectState> emit,
  ) async {
    emit(state.copyWith(status: AuthRedirectStateStatus.loading));
    final result = await getAuthStatusUseCase.call();
    // await Future.delayed(const Duration(minutes: 5));
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthRedirectStateStatus.toOnboarding));
      },
      (authStatus) {
        if (!authStatus.isAuthenticated) {
          emit(state.copyWith(status: AuthRedirectStateStatus.toOnboarding));
        } else if (!authStatus.hasUserData) {
          emit(
            state.copyWith(status: AuthRedirectStateStatus.toPersonalization),
          );
        } else {
          emit(state.copyWith(status: AuthRedirectStateStatus.toHome));
        }
      },
    );
  }
}
