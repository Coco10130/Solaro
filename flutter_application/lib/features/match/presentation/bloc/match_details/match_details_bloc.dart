import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/match/domain/entity/partner_details_entity.dart';

import 'match_details_event.dart';
import 'match_details_state.dart';

class MatchDetailsBloc extends Bloc<MatchDetailsEvent, MatchDetailsState> {
  MatchDetailsBloc() : super(const MatchDetailsState()) {
    on<MatchPersonEvent>((event, emit) {});
    on<SelectRelationshipTypeEvent>(_selectRelationshipTypeEvent);
    on<NameEvent>(_nameEvent);
    on<ShowDataEvent>(_showDataEvent);
    on<BirthDateEvent>(_birthDateEvent);
    on<BirthTimeEvent>(_birthTimeEvent);
    on<BirthPlaceEvent>(_birthPlaceEvent);
  }

  void _selectRelationshipTypeEvent(
    SelectRelationshipTypeEvent event,
    Emitter<MatchDetailsState> emit,
  ) {
    emit(state.copyWith(relationshipType: event.relationshipType));
  }

  void _nameEvent(NameEvent event, Emitter<MatchDetailsState> emit) {
    emit(state.copyWith(name: event.name));
  }

  void _birthDateEvent(BirthDateEvent event, Emitter<MatchDetailsState> emit) {
    emit(state.copyWith(birthDate: event.birthDate));
  }

  void _birthTimeEvent(BirthTimeEvent event, Emitter<MatchDetailsState> emit) {
    emit(state.copyWith(birthTime: event.birthTime));
  }

  void _birthPlaceEvent(
    BirthPlaceEvent event,
    Emitter<MatchDetailsState> emit,
  ) {
    emit(
      state.copyWith(
        birthPlace: event.birthPlace,
        lon: event.lon,
        lat: event.lat,
      ),
    );
  }

  void _showDataEvent(ShowDataEvent event, Emitter<MatchDetailsState> emit) {
    final details = PartnerDetailsEntity.fromState(state);
    log("Partner Name: ${details.name}");
    log("Partner Birth Date: ${details.birthDate}");
    log("Partner Birth Time: ${details.birthTime}");
    log(
      "Partner Birth Place: ${details.birthPlace}, ${details.lon}, ${details.lat}",
    );
  }
}
