import 'package:flutter_application/features/home/domain/usecases/get_personal_number_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'personal_number_event.dart';
import 'personal_number_state.dart';

class PersonalNumberBloc
    extends Bloc<PersonalNumberEvent, PersonalNumberState> {
  final GetPersonalNumberUseCase getPersonalNumberUseCase;

  PersonalNumberBloc({required this.getPersonalNumberUseCase})
    : super(const PersonalNumberState()) {
    on<GetPersonalNumberEvent>(_getPersonalNumberEvent);
  }

  Future<void> _getPersonalNumberEvent(
    GetPersonalNumberEvent event,
    Emitter<PersonalNumberState> emit,
  ) async {
    emit(state.copyWith(status: PersonalNumberStateStatus.loading));

    try {
      final result = await getPersonalNumberUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: PersonalNumberStateStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (data) => emit(
          state.copyWith(
            status: PersonalNumberStateStatus.success,
            personalNumberEntity: data,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PersonalNumberStateStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
