import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_main_theme_use_case.dart';

import 'main_theme_event.dart';
import 'main_theme_state.dart';

class MainThemeBloc extends Bloc<MainThemeEvent, MainThemeState> {
  final GetMainThemeUseCase getMainThemeUseCase;

  MainThemeBloc({required this.getMainThemeUseCase})
    : super(const MainThemeState()) {
    on<GetMainThemeEvent>(_getMainThemeEvent);
  }

  Future<void> _getMainThemeEvent(
    GetMainThemeEvent event,
    Emitter<MainThemeState> emit,
  ) async {
    emit(state.copyWith(status: MainThemeStateStatus.loading));
    try {
      final result = await getMainThemeUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: MainThemeStateStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (data) => emit(
          state.copyWith(
            status: MainThemeStateStatus.success,
            mainThemeEntity: data,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MainThemeStateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
