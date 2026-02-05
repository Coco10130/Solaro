import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/domain/entity/partner_details_entity.dart';

import 'match_details_event.dart';
import 'match_details_state.dart';

class MatchDetailsBloc extends Bloc<MatchDetailsEvent, MatchDetailsState> {
  MatchDetailsBloc() : super(const MatchDetailsState()) {
    on<PictureEvent>(_pictureEvent);
    on<SelectRelationshipTypeEvent>(_selectRelationshipTypeEvent);
    on<NameEvent>(_nameEvent);
    on<ShowDataEvent>(_showDataEvent);
    on<BirthDateEvent>(_birthDateEvent);
    on<BirthTimeEvent>(_birthTimeEvent);
    on<BirthPlaceEvent>(_birthPlaceEvent);
  }
  void _pictureEvent(PictureEvent event, Emitter<MatchDetailsState> emit) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(personBImage: event.picture);
    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _selectRelationshipTypeEvent(
    SelectRelationshipTypeEvent event,
    Emitter<MatchDetailsState> emit,
  ) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(
      relationshipType: event.relationshipType,
    );
    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _nameEvent(NameEvent event, Emitter<MatchDetailsState> emit) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(
      personB: entity.personB.copyWith(name: event.name),
    );

    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _birthDateEvent(BirthDateEvent event, Emitter<MatchDetailsState> emit) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(
      personB: entity.personB.copyWith(birthDate: event.birthDate),
    );

    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _birthTimeEvent(BirthTimeEvent event, Emitter<MatchDetailsState> emit) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(
      personB: entity.personB.copyWith(birthTime: event.birthTime),
    );

    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _birthPlaceEvent(
    BirthPlaceEvent event,
    Emitter<MatchDetailsState> emit,
  ) {
    final entity = state.matchEntity ?? _emptyEntity();
    final updatedEntity = entity.copyWith(
      personB: entity.personB.copyWith(
        birthPlace: event.birthPlace,
        lon: event.lon,
        lat: event.lat,
      ),
    );

    emit(state.copyWith(matchEntity: updatedEntity));
  }

  void _showDataEvent(ShowDataEvent event, Emitter<MatchDetailsState> emit) {
    final entity = state.matchEntity?.personB;

    log("Relationship Type: ${state.matchEntity?.relationshipType}");
    log("Partner Name: ${entity?.name}");
    log("Partner Birth Date: ${entity?.birthDate}");
    log("Partner Birth Time: ${entity?.birthTime}");
    log(
      "Partner Birth Place: ${entity?.birthPlace}, ${entity?.lon}, ${entity?.lat}",
    );
    log("Partner Timezone: ${entity?.timezone ?? "Asia/Manila"}");
  }

  MatchEntity _emptyEntity() {
    return MatchEntity(
      personB: PartnerDetailsEntity(),
      relationshipType: "",
      personBImage: "",
    );
  }
}
