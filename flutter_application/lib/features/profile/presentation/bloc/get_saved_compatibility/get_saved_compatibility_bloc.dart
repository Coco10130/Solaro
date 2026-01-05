import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/profile/domain/usecase/get_saved_compatibility_use_case.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_event.dart';
import 'package:flutter_application/features/profile/presentation/bloc/get_saved_compatibility/get_saved_compatibility_state.dart';

class GetSavedCompatibilityBloc
    extends Bloc<GetSavedCompatibilityEvent, GetSavedCompatibilityState> {
  final GetSavedCompatibilityUseCase getSavedCompatibilityUseCase;
  GetSavedCompatibilityBloc({required this.getSavedCompatibilityUseCase})
    : super(
        GetSavedCompatibilityState(
          status: GetSavedCompatibilityStateStatus.initial,
        ),
      ) {
    on<GetSavedCompatibility>(_getSavedCompatibility);
  }

  Future<void> _getSavedCompatibility(
    GetSavedCompatibility event,
    Emitter<GetSavedCompatibilityState> emit,
  ) async {
    emit(state.copyWith(status: GetSavedCompatibilityStateStatus.loading));
    final result = await getSavedCompatibilityUseCase.call();
    result.fold(
      (failed) => emit(
        state.copyWith(
          status: GetSavedCompatibilityStateStatus.failed,
          errorMessage: failed.message,
        ),
      ),
      (success) => emit(
        state.copyWith(
          status: GetSavedCompatibilityStateStatus.success,
          entity: success,
        ),
      ),
    );
  }
}
