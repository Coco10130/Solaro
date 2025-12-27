import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/pages_navigation/pages_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/pages_navigation/pages_navigation_state.dart';

class PagesNavigationBloc
    extends Bloc<PagesNavigationEvent, PagesNavigationState> {
  PagesNavigationBloc() : super(PagesNavigationState.initial()) {
    on<NextPageRequestedEvent>(_onNextPageRequested);
    on<PreviousPageRequestedEvent>(_onPreviousPageRequested);
  }

  void _onNextPageRequested(
    NextPageRequestedEvent event,
    Emitter<PagesNavigationState> emit,
  ) {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
    }
  }

  void _onPreviousPageRequested(
    PreviousPageRequestedEvent event,
    Emitter<PagesNavigationState> emit,
  ) {
    if (!state.isFirstPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
    }
  }
}
