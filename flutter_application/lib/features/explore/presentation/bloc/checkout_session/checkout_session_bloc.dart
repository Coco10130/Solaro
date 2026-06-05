import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/usecase/post_checkout_session_use_case.dart';
import 'checkout_session_event.dart';
import 'checkout_session_state.dart';

class CheckoutSessionBloc
    extends Bloc<CheckoutSessionEvent, CheckoutSessionState> {
  final PostCheckoutSessionUseCase postCheckoutSessionUseCase;

  CheckoutSessionBloc({required this.postCheckoutSessionUseCase})
    : super(
        const CheckoutSessionState(status: CheckoutSessionStateStatus.initial),
      ) {
    on<PostCheckoutSessionEvent>(_onPostCheckoutSession);
  }

  FutureOr<void> _onPostCheckoutSession(
    PostCheckoutSessionEvent event,
    Emitter<CheckoutSessionState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutSessionStateStatus.loading));

    try {
      final result = await postCheckoutSessionUseCase.call();
      await Future.delayed(const Duration(seconds: 3));
      result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: CheckoutSessionStateStatus.failure,
              errorMessage: failure.message,
            ),
          );
        },
        (clientSecret) async {
          emit(
            state.copyWith(
              status: CheckoutSessionStateStatus.success,
              clientSecret: clientSecret,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CheckoutSessionStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
