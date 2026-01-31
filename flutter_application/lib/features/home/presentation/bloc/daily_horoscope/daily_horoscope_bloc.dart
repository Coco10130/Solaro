import 'package:flutter_application/features/home/domain/usecases/get_daily_horoscope_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'daily_horoscope_event.dart';
import 'daily_horoscope_state.dart';

class DailyHoroscopeBloc
    extends Bloc<DailyHoroscopeEvent, DailyHoroscopeState> {
  final GetDailyHoroscopeUseCase getDailyHoroscopeUseCase;

  DailyHoroscopeBloc({required this.getDailyHoroscopeUseCase})
    : super(const DailyHoroscopeState()) {
    on<GetDailyHoroscopeEvent>(_getDailyHoroscopeEvent);
  }

  Future<void> _getDailyHoroscopeEvent(
    GetDailyHoroscopeEvent event,
    Emitter<DailyHoroscopeState> emit,
  ) async {
    emit(state.copyWith(status: DailyHoroscopeStateStatus.loading));

    try {
      final response = await getDailyHoroscopeUseCase.call();
      response.fold(
        (failure) {
          emit(
            state.copyWith(
              status: DailyHoroscopeStateStatus.error,
              errorMessage: failure.message,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              status: DailyHoroscopeStateStatus.success,
              dailyHoroscopeResponseEntity: data,
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DailyHoroscopeStateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
