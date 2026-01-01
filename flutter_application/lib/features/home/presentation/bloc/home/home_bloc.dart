import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/home/domain/usecases/cosmic_tips_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_cosmic_insight_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_guidance_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/daily_status_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/elemental_insight_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/natal_summary_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/planetary_hours_info_use_case.dart';
import 'package:flutter_application/features/home/domain/usecases/planetary_hours_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final NatalSummaryUseCase natalSummaryUseCase;
  final DailyStatusUseCase dailyStatusUseCase;
  final CosmicTipsUseCase cosmicTipsUseCase;
  final PlanetaryHoursUseCase planetaryHoursUseCase;
  final DailyCosmicInsightUseCase dailyCosmicInsightUseCase;
  final ElementalInsightUseCase elementalInsightUseCase;
  final DailyGuidanceUseCase dailyGuidanceUseCase;
  final PlanetaryHoursInfoUseCase planetaryHoursInfoUseCase;

  HomeBloc({
    required this.natalSummaryUseCase,
    required this.dailyStatusUseCase,
    required this.cosmicTipsUseCase,
    required this.planetaryHoursUseCase,
    required this.dailyCosmicInsightUseCase,
    required this.elementalInsightUseCase,
    required this.dailyGuidanceUseCase,
    required this.planetaryHoursInfoUseCase,
  }) : super(const HomeState()) {
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
    on<FetchDailyStatusEvent>(_fetchDailyStatus);
    on<FetchCosmicTipsEvent>(_fetchCosmicTips);
    on<FetchPlanetaryHoursEvent>(_fetchPlanetaryHours);
    on<FetchDailyComicInsightsEvent>(_fetchDailyComicInsights);
    on<FetchElementalInsightEvent>(_fetchElementalInsight);
    on<FetchDailyGuidanceEvent>(_fetchDailyGuidance);
    on<FetchPlanetaryHoursInfoEvent>(_fetchPlanetaryHoursInfoEvent);
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(natalSummaryStatus: HomeStateStatus.loading));

    final response = await natalSummaryUseCase.call();
    response.fold(
      (failure) => emit(
        state.copyWith(
          natalSummaryStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          natalSummaryStatus: HomeStateStatus.success,
          natalSummaryEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchDailyStatus(
    FetchDailyStatusEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(dailyStatusStatus: HomeStateStatus.loading));

    final timezone = TimeUtils.getTimezoneOffsetHours();
    final response = await dailyStatusUseCase.call(params: timezone);
    response.fold(
      (failure) => emit(
        state.copyWith(
          dailyStatusStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          dailyStatusStatus: HomeStateStatus.success,
          dailyStatusEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchCosmicTips(
    FetchCosmicTipsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(cosmicTipsStatus: HomeStateStatus.loading));

    final timezone = TimeUtils.getTimezoneOffsetHours();
    final response = await cosmicTipsUseCase.call(params: timezone);
    response.fold(
      (failure) => emit(
        state.copyWith(
          cosmicTipsStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          cosmicTipsStatus: HomeStateStatus.success,
          cosmicTipsEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchPlanetaryHours(
    FetchPlanetaryHoursEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(planetaryHoursStatus: HomeStateStatus.loading));

    final response = await planetaryHoursUseCase.call();
    response.fold(
      (failure) => emit(
        state.copyWith(
          planetaryHoursStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          planetaryHoursStatus: HomeStateStatus.success,
          planetaryHoursEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchDailyComicInsights(
    FetchDailyComicInsightsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(dailyCosmicInsightStatus: HomeStateStatus.loading));
    final timezone = TimeUtils.getTimezoneOffsetHours();
    final response = await dailyCosmicInsightUseCase.call(params: timezone);
    response.fold(
      (failure) => emit(
        state.copyWith(
          dailyCosmicInsightStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          dailyCosmicInsightStatus: HomeStateStatus.success,
          dailyCosmicInsightEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchElementalInsight(
    FetchElementalInsightEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(elementalInsightStatus: HomeStateStatus.loading));
    final timezone = TimeUtils.getTimezoneOffsetHours();
    final response = await elementalInsightUseCase.call(params: timezone);
    response.fold(
      (failure) => emit(
        state.copyWith(
          elementalInsightStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          elementalInsightStatus: HomeStateStatus.success,
          elementalInsightEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchDailyGuidance(
    FetchDailyGuidanceEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(dailyGuidanceStatus: HomeStateStatus.loading));
    final timezone = TimeUtils.getTimezoneOffsetHours();
    final response = await dailyGuidanceUseCase.call(params: timezone);
    response.fold(
      (failure) => emit(
        state.copyWith(
          dailyGuidanceStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          dailyGuidanceStatus: HomeStateStatus.success,
          dailyGuidanceEntity: data,
        ),
      ),
    );
  }

  Future<void> _fetchPlanetaryHoursInfoEvent(
    FetchPlanetaryHoursInfoEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(planetaryHoursInfoStatus: HomeStateStatus.loading));
    final response = await planetaryHoursInfoUseCase.call(params: event.planet);
    response.fold(
      (failure) => emit(
        state.copyWith(
          planetaryHoursInfoStatus: HomeStateStatus.failed,
          errorMessage: failure.message,
        ),
      ),
      (data) => emit(
        state.copyWith(
          planetaryHoursInfoStatus: HomeStateStatus.success,
          planetaryHoursInfoEntity: data,
        ),
      ),
    );
  }
}
