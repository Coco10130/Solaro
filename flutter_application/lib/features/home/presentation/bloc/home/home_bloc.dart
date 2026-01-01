import 'package:bloc/bloc.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/home/domain/usecases/cosmic_tips_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_status_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/natal_summary_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final NatalSummaryUseCase natalSummaryUseCase;
  final DailyStatusUseCase dailyStatusUseCase;
  final CosmicTipsUseCase cosmicTipsUseCase;

  HomeBloc({
    required this.natalSummaryUseCase,
    required this.dailyStatusUseCase,
    required this.cosmicTipsUseCase,
  }) : super(HomeState(status: HomeStateStatus.initial)) {
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
    on<FetchDailyStatusEvent>(_fetchDailyStatusEvent);
    on<FetchCosmicTipsEvent>(_fetchCosmicTipsEvent);
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStateStatus.loading));
    final result = await natalSummaryUseCase.call();
    result.fold(
      (failed) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.failed,
            errorMessage: failed.message,
          ),
        ),
      },
      (success) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.success,
            natalSummaryEntity: success,
          ),
        ),
      },
    );
  }

  Future<void> _fetchDailyStatusEvent(
    FetchDailyStatusEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStateStatus.loading));
    final userTimezone = TimeUtils.getTimezoneOffsetHours();
    final result = await dailyStatusUseCase.call(params: userTimezone);
    result.fold(
      (failed) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.failed,
            errorMessage: failed.message,
          ),
        ),
      },
      (success) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.success,
            dailyStatusEntity: success,
          ),
        ),
      },
    );
  }

  Future<void> _fetchCosmicTipsEvent(
    FetchCosmicTipsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStateStatus.loading));
    final userTimezone = TimeUtils.getTimezoneOffsetHours();
    final result = await cosmicTipsUseCase.call(params: userTimezone);
    result.fold(
      (failed) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.failed,
            errorMessage: failed.message,
          ),
        ),
      },
      (success) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.success,
            cosmicTipsEntity: success,
          ),
        ),
      },
    );
  }
}
