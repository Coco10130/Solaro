import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/entity/person_entity.dart';
import 'connect_navigation_event.dart';
import 'connect_navigation_state.dart';

class ConnectNavigationBloc
    extends Bloc<ConnectNavigationEvent, ConnectNavigationState> {
  ConnectNavigationBloc() : super(ConnectNavigationState.initial()) {
    on<NextPageRequestedEvent>(_onNextPageRequested);
    on<PreviousPageRequestedEvent>(_onPreviousPageRequested);
    on<PictureEvent>(_onPersonFieldEvent);
    on<NameEvent>(_onPersonFieldEvent);
    on<DateOfBirthEvent>(_onPersonFieldEvent);
    on<TimeOfBirthEvent>(_onPersonFieldEvent);
    on<PlaceOfBirthEvent>(_onPersonFieldEvent);
    on<StartPersonBPhaseEvent>(_onStartPersonBPhaseEvent);
    on<ShowDataEvent>(_onShowDataEvent);
  }

  // ---------------- Navigation ----------------
  void _onNextPageRequested(
    NextPageRequestedEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
    }
  }

  void _onPreviousPageRequested(
    PreviousPageRequestedEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (!state.isFirstPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
    }
  }

  // ---------------- Generic Person Field Event ----------------
  void _onPersonFieldEvent(
    ConnectNavigationEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    final currentEntity = state.entity ?? _emptyEntity();

    if (event is PictureEvent) {
      final updatedEntity = event.person == 'personA'
          ? currentEntity.copyWith(personAImage: event.picture)
          : currentEntity.copyWith(personBImage: event.picture);

      emit(state.copyWith(entity: updatedEntity));
    }

    if (event is NameEvent) {
      final updatedEntity = event.person == 'personA'
          ? currentEntity.copyWith(
              personA: currentEntity.personA.copyWith(name: event.name),
            )
          : currentEntity.copyWith(
              personB: currentEntity.personB.copyWith(name: event.name),
            );
      emit(state.copyWith(entity: updatedEntity));
    }

    if (event is DateOfBirthEvent) {
      final updatedEntity = event.person == 'personA'
          ? currentEntity.copyWith(
              personA: currentEntity.personA.copyWith(
                dateOfBirth: event.dateOfBirth,
              ),
            )
          : currentEntity.copyWith(
              personB: currentEntity.personB.copyWith(
                dateOfBirth: event.dateOfBirth,
              ),
            );
      emit(state.copyWith(entity: updatedEntity));
    }

    if (event is TimeOfBirthEvent) {
      final updatedEntity = event.person == 'personA'
          ? currentEntity.copyWith(
              personA: currentEntity.personA.copyWith(
                timeOfBirth: event.timeOfBirth,
              ),
            )
          : currentEntity.copyWith(
              personB: currentEntity.personB.copyWith(
                timeOfBirth: event.timeOfBirth,
              ),
            );
      emit(state.copyWith(entity: updatedEntity));
    }

    if (event is PlaceOfBirthEvent) {
      final updatedEntity = event.person == 'personA'
          ? currentEntity.copyWith(
              personA: currentEntity.personA.copyWith(
                place: event.place,
                latitude: event.latitude,
                longitude: event.longitude,
                timezone: event.timezone,
              ),
            )
          : currentEntity.copyWith(
              personB: currentEntity.personB.copyWith(
                place: event.place,
                latitude: event.latitude,
                longitude: event.longitude,
                timezone: event.timezone,
              ),
            );
      emit(state.copyWith(entity: updatedEntity));
    }
  }

  // ---------------- Person B Phase ----------------
  void _onStartPersonBPhaseEvent(
    StartPersonBPhaseEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    emit(state.copyWith(currentPageIndex: 0, isEditingPersonA: false));
  }

  // ---------------- Show Data ----------------
  void _onShowDataEvent(
    ShowDataEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    log("ShowDataEvent fired. Entity: ${state.entity}");
  }

  // ---------------- Helper ----------------
  CheckCompatibilityEntity _emptyEntity() {
    return CheckCompatibilityEntity(
      personA: PersonEntity(),
      personB: PersonEntity(),
      personAImage: '',
      personBImage: '',
    );
  }
}
