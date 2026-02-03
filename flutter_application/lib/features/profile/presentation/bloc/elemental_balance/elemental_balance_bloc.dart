import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/profile/domain/usecases/get_elemental_balance_use_case.dart';

import 'elemental_balance_event.dart';
import 'elemental_balance_state.dart';

class ElementalBalanceBloc
    extends Bloc<ElementalBalanceEvent, ElementalBalanceState> {
  final GetElementalBalanceUseCase getElementalBalanceUseCase;

  ElementalBalanceBloc({required this.getElementalBalanceUseCase})
    : super(const ElementalBalanceState()) {
    on<GetElementalBalanceEvent>(_getElementalBalanceEvent);
  }

  Future<void> _getElementalBalanceEvent(
    GetElementalBalanceEvent event,
    Emitter<ElementalBalanceState> emit,
  ) async {
    emit(state.copyWith(status: ElementalBalanceStateStatus.loading));
    final result = await getElementalBalanceUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ElementalBalanceStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (elementalBalance) {
        emit(
          state.copyWith(
            status: ElementalBalanceStateStatus.success,
            elementalBalance: elementalBalance,
          ),
        );
      },
    );
  }
}
