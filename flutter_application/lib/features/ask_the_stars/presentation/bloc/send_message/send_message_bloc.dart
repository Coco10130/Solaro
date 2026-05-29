import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/ask_the_stars/domain/usecase/send_message_use_case.dart';

import 'send_message_event.dart';
import 'send_message_state.dart';

class SendMessageBloc extends Bloc<SendMessageEvent, SendMessageState> {
  final SendMessageUseCase sendMessageUseCase;

  SendMessageBloc({required this.sendMessageUseCase})
    : super(const SendMessageState(status: SendMessageStateStatus.initial)) {
    on<AskEvent>(_askEvent);
  }

  FutureOr<void> _askEvent(
    AskEvent event,
    Emitter<SendMessageState> emit,
  ) async {
    emit(state.copyWith(status: SendMessageStateStatus.loading));
    try {
      final result = await sendMessageUseCase.call(params: event.request);
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: SendMessageStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (response) => emit(
          state.copyWith(
            status: SendMessageStateStatus.success,
            response: response,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SendMessageStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
