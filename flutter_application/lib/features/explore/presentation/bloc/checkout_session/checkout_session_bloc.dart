import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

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
    on<InitStripeEvent>(_initStripeEvent);
  }

  FutureOr<void> _onPostCheckoutSession(
    PostCheckoutSessionEvent event,
    Emitter<CheckoutSessionState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutSessionStateStatus.loading));

    try {
      final result = await postCheckoutSessionUseCase.call();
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
          emit(state.copyWith(status: CheckoutSessionStateStatus.success));
          await Stripe.instance.initPaymentSheet(
            paymentSheetParameters: SetupPaymentSheetParameters(
              paymentIntentClientSecret: clientSecret,
              merchantDisplayName: 'Solaro',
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

  FutureOr<void> _initStripeEvent(
    InitStripeEvent event,
    Emitter<CheckoutSessionState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutSessionStateStatus.loading));
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: event.clientSecret,
          merchantDisplayName: 'Solaro',
        ),
      );
      emit(state.copyWith(status: CheckoutSessionStateStatus.success));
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
