import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecases/send_otp_use_case.dart';

import 'send_otp_event.dart';
import 'send_otp_state.dart';

class SendOtpBloc extends Bloc<SendOtpEvent, SendOtpState> {
  final SendOtpUseCase sendOtpUseCase;
  SendOtpBloc({required this.sendOtpUseCase})
    : super(const SendOtpState(status: SendOtpStateStatus.initial)) {
    on<SendOtp>(_sendOtp);
  }

  FutureOr<void> _sendOtp(SendOtp event, Emitter<SendOtpState> emit) async {
    emit(state.copyWith(status: SendOtpStateStatus.loading));
    try {
      final result = await sendOtpUseCase.call(params: event.email!);
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: SendOtpStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (hash) => emit(
          state.copyWith(
            status: SendOtpStateStatus.success,
            hash: hash,
            email: event.email,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SendOtpStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
