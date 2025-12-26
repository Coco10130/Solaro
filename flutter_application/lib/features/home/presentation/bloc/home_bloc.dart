import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application/core/utils/time_utils.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_info_entity.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'package:meta/meta.dart';

import '../../../auth/domain/entities/user_entities.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCases homeUseCases;

  HomeBloc({required this.homeUseCases}) : super(HomeState.initial()) {
    on<FetchUserEvent>(_fetchUserProfile);
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
    on<FetchPlanetaryHoursEvent>(_fetchPlanetaryHours);
    on<FetchElementalInsightEvent>(_fetchElementalInsight);
    on<FetchDailyGuidanceEvent>(_fetchDailyGuidance);
    on<FetchCosmicInsightEvent>(_fetchCosmicInsight);
    on<FetchLunarInfoEvent>(_fetchLunarInfo);
    // on<LoadHomeUserEvent>(_getCachedUser);
    on<FetchCosmicTipsEvent>(_fetchCosmicTips);
    on<FetchPlanetaryHoursInfoEvent>(_fetchPlanetaryHoursInfoEvent);
  }

  Future<void> _fetchUserProfile(FetchUserEvent event, Emitter emit) async {
    emit(state.copyWith(userStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.getUserProfile();

      result.fold(
        (failure) => emit(
          state.copyWith(
            userStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (userProfile) => emit(
          state.copyWith(userStatus: HomeStatus.success, user: userProfile),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          userStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(natalStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.getNatalSummary();

      result.fold(
        (failure) => emit(
          state.copyWith(
            natalStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (natalSummary) => emit(
          state.copyWith(
            natalStatus: HomeStatus.success,
            natalSummary: natalSummary,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          natalStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchPlanetaryHours(
    FetchPlanetaryHoursEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(planetaryStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.fetchPlanetaryHours();

      result.fold(
        (failure) => emit(
          state.copyWith(
            planetaryStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (planetaryHours) => emit(
          state.copyWith(
            planetaryStatus: HomeStatus.success,
            planetaryHours: planetaryHours,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          planetaryStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchElementalInsight(
    FetchElementalInsightEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(elementalStatus: HomeStatus.loading));
    try {
      final userTimezone = TimeUtils.getTimezoneOffsetHours();
      final result = await homeUseCases.fetchElementalInsight(userTimezone);

      result.fold(
        (failure) => emit(
          state.copyWith(
            elementalStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (elementalInsight) => emit(
          state.copyWith(
            elementalStatus: HomeStatus.success,
            elementalInsight: elementalInsight,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          elementalStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchDailyGuidance(
    FetchDailyGuidanceEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(dailyGuidanceStatus: HomeStatus.loading));
    try {
      final userTimezone = TimeUtils.getTimezoneOffsetHours();
      final result = await homeUseCases.fetchDailyGuidance(userTimezone);

      result.fold(
        (failure) => emit(
          state.copyWith(
            dailyGuidanceStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (dailyGuidance) => emit(
          state.copyWith(
            dailyGuidanceStatus: HomeStatus.success,
            dailyGuidance: dailyGuidance,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          dailyGuidanceStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchCosmicInsight(
    FetchCosmicInsightEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(cosmicInsightStatus: HomeStatus.loading));
    try {
      final userTimezone = TimeUtils.getTimezoneOffsetHours();
      final result = await homeUseCases.fetchCosmicInsight(userTimezone);

      result.fold(
        (failure) => emit(
          state.copyWith(
            cosmicInsightStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (cosmicInsight) => emit(
          state.copyWith(
            cosmicInsightStatus: HomeStatus.success,
            cosmicInsight: cosmicInsight,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          cosmicInsightStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchLunarInfo(FetchLunarInfoEvent event, Emitter emit) async {
    emit(state.copyWith(lunarInfoStatus: HomeStatus.loading));
    try {
      final userTimezone = TimeUtils.getTimezoneOffsetHours();
      final result = await homeUseCases.fetchLunarInfo(userTimezone);

      result.fold(
        (failure) => emit(
          state.copyWith(
            lunarInfoStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (lunarInfo) => emit(
          state.copyWith(
            lunarInfoStatus: HomeStatus.success,
            lunarInfo: lunarInfo,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          lunarInfoStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchPlanetaryHoursInfoEvent(
    FetchPlanetaryHoursInfoEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(planetaryHoursInfoStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.fetchPlanetaryHoursInfo(event.planet);

      result.fold(
        (failure) => emit(
          state.copyWith(
            planetaryHoursInfoStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (planetInfo) => emit(
          state.copyWith(
            planetaryHoursInfoStatus: HomeStatus.success,
            planetaryHoursInfo: planetInfo,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          planetaryHoursInfoStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchCosmicTips(
    FetchCosmicTipsEvent event,
    Emitter emit,
  ) async {
    log("FETCHING COSMIC TIPS");
    emit(state.copyWith(cosmicTipsStatus: HomeStatus.loading));
    try {
      final userTimezone = TimeUtils.getTimezoneOffsetHours();
      final result = await homeUseCases.fetchCosmicTips(userTimezone);

      result.fold(
        (failure) => emit(
          state.copyWith(
            cosmicTipsStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (cosmicTips) => emit(
          state.copyWith(
            cosmicTipsStatus: HomeStatus.success,
            cosmicTips: cosmicTips,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          cosmicTipsStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // Future<void> _getCachedUser(
  //   LoadHomeUserEvent event,
  //   Emitter<HomeState> emit,
  // ) async {
  //   final user = await homeUseCases.getCachedUser();

  //   if (user != null) {
  //     log("User found: ${user.userName}");
  //     emit(state.copyWith(user: user));
  //   } else {
  //     log("User not found");
  //   }
  // }
}
