import 'package:flutter_application/features/personalization/domain/usecase/personalization_use_case.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_state.dart';
import 'package:flutter_application/features/personalization/presentation/widgets/personalization_imports.dart';

class PersonalizationBloc
    extends Bloc<PersonalizationEvent, PersonalizationState> {
  final PersonalizationUseCase personalizationUseCase;
  PersonalizationBloc({required this.personalizationUseCase})
    : super(PersonalizationState(status: PersonalizationStateStatus.initial)) {
    on<CreateUserInfoEvent>(_createUserInfoEvent);
  }

  Future<void> _createUserInfoEvent(
    CreateUserInfoEvent event,
    Emitter<PersonalizationState> emit,
  ) async {
    emit(
      state.copyWith(status: PersonalizationStateStatus.loading, progress: 0.0),
    );

    emit(state.copyWith(progress: 0.2));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.4));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.6));

    final result = await personalizationUseCase.call(params: event.request);

    // Handle the result with proper async/await
    await result.fold(
      (failure) async {
        // Remove the Set literal syntax {}
        emit(
          state.copyWith(
            status: PersonalizationStateStatus.failed,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        emit(state.copyWith(progress: 0.8));
        await Future.delayed(const Duration(milliseconds: 500));

        emit(state.copyWith(progress: 0.95));
        await Future.delayed(const Duration(milliseconds: 300));

        emit(
          state.copyWith(
            status: PersonalizationStateStatus.success,
            progress: 1.0,
          ),
        );
      },
    );
  }
}
