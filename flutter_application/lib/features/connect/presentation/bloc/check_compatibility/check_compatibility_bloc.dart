import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/connect/domain/usecase/check_compatibility_use_case.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/check_compatibility/check_compatibility_state.dart';

class CheckCompatibilityBloc
    extends Bloc<CheckCompatibilityEvent, CheckCompatibilityState> {
  final CheckCompatibilityUseCase checkCompatibilityUseCase;
  CheckCompatibilityBloc({required this.checkCompatibilityUseCase})
    : super(const CheckCompatibilityState()) {
    on<CheckCompatibility>(_checkCompatibility);
  }

  Future<void> _checkCompatibility(
    CheckCompatibility event,
    Emitter<CheckCompatibilityState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CheckCompatibilityStateStatus.loading,
        progress: 0.0,
      ),
    );

    emit(state.copyWith(progress: 0.2));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.4));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.6));
    final result = await checkCompatibilityUseCase.call(params: event.entity);
    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            errorMessage: failure.message,
            status: CheckCompatibilityStateStatus.failed,
          ),
        );
      },
      (success) async {
        emit(state.copyWith(progress: 0.8));
        await Future.delayed(const Duration(milliseconds: 500));

        emit(state.copyWith(progress: 0.95));
        await Future.delayed(const Duration(milliseconds: 300));
        emit(
          state.copyWith(
            status: CheckCompatibilityStateStatus.success,
            response: success,
            progress: 1.0,
          ),
        );
      },
    );
  }
}
