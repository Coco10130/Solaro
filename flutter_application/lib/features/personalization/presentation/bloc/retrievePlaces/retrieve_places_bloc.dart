import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/personalization/domain/usecases/retrieve_place_usecases.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_event.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/retrievePlaces/retrieve_places_state.dart';

class RetrievePlacesBloc
    extends Bloc<RetrievePlacesEvent, RetrievePlacesState> {
  final RetrievePlaceUsecases retrievePlaceUsecases;
  RetrievePlacesBloc({required this.retrievePlaceUsecases})
    : super(RetrievePlacesState.initial()) {
    // on<RetrieveEvent>(_retrieveEvent);
  }

  // Future<void> _retrieveEvent(RetrieveEvent event, Emitter emit) async {
  //   emit(state.copyWith(status: RetrievePlacesStateStatus.loading));
  //   try {
  //     final result = await retrievePlaceUsecases.retrievePlaces(
  //       mapboxId: event.mapboxId,
  //       sessionToken: event.sessionToken,
  //       mapboxToken: event.mapboxToken,
  //     );
  //     result.fold(
  //       (failure) => emit(
  //         state.copyWith(
  //           status: RetrievePlacesStateStatus.failed,
  //           errorMessage: failure.message,
  //         ),
  //       ),
  //       (mapboxPLacesEntity) => emit(
  //         state.copyWith(
  //           status: RetrievePlacesStateStatus.success,
  //           mapboxPlacesEntity: mapboxPLacesEntity,
  //         ),
  //       ),
  //     );
  //   } catch (e) {
  //     emit(
  //       state.copyWith(
  //         status: RetrievePlacesStateStatus.failed,
  //         errorMessage: e.toString(),
  //       ),
  //     );
  //   }
  // }
}
