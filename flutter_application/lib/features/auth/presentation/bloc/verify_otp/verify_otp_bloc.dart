import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/auth/domain/usecases/verify_otp_use_case.dart';

import 'verify_otp_event.dart';
import 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final VerifyOtpUseCase verifyOtpUseCase;
  VerifyOtpBloc({
    required this.verifyOtpUseCase,
  }) : super(const VerifyOtpState(status: VerifyOtpStateStatus.initial)) {
    on<VerifyOtp>(_verifyOtp);
  }

  FutureOr<void> _verifyOtp(
    VerifyOtp event,
    Emitter<VerifyOtpState> emit,
  ) async {
    emit(state.copyWith(status: VerifyOtpStateStatus.loading));
    try {
      final result = await verifyOtpUseCase.call(params: event.entity);
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: VerifyOtpStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (_) {
          emit(state.copyWith(status: VerifyOtpStateStatus.success));
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: VerifyOtpStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
