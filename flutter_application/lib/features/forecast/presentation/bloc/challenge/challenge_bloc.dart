import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_challenge_use_case.dart';

import 'challenge_event.dart';
import 'challenge_state.dart';

class ChallengeBloc extends Bloc<ChallengeEvent, ChallengeState> {
  final GetChallengeUseCase getChallengeUseCase;

  ChallengeBloc({required this.getChallengeUseCase})
    : super(const ChallengeState()) {
    on<GetChallengeEvent>(_getChallengeEvent);
  }

  Future<void> _getChallengeEvent(
    GetChallengeEvent event,
    Emitter<ChallengeState> emit,
  ) async {
    emit(
      state.copyWith(status: ChallengeStateStatus.loading, errorMessage: null),
    );

    final result = await getChallengeUseCase();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ChallengeStateStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (challenge) {
        emit(
          state.copyWith(
            status: ChallengeStateStatus.success,
            challengeEntity: challenge,
          ),
        );
      },
    );
  }
}
