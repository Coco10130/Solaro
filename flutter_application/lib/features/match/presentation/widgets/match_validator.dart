import 'package:flutter_application/features/match/presentation/bloc/image_picker/image_picker_state.dart';
import 'package:flutter_application/features/match/presentation/bloc/match_details/match_details_state.dart';

class MatchValidator {
  static bool isFormValid(
    MatchDetailsState matchDetailsState,
    ImagePickerState imagePickerState,
  ) {
    final personB = matchDetailsState.matchEntity?.personB;

    // Check if picture is uploaded
    final hasPicture =
        imagePickerState.picture != null &&
        imagePickerState.picture!.isNotEmpty;

    // Check if relationship type is selected
    final hasRelationshipType =
        matchDetailsState.matchEntity?.relationshipType != null &&
        matchDetailsState.matchEntity!.relationshipType.isNotEmpty;

    // Check if person details are filled
    final hasName = personB?.name != null && personB!.name!.isNotEmpty;
    final hasBirthDate =
        personB?.birthDate != null && personB!.birthDate!.isNotEmpty;
    final hasBirthPlace =
        personB?.birthPlace != null && personB!.birthPlace!.isNotEmpty;

    return hasPicture &&
        hasRelationshipType &&
        hasName &&
        hasBirthDate &&
        hasBirthPlace;
  }

  static String? getValidationMessage(
    MatchDetailsState matchDetailsState,
    ImagePickerState imagePickerState,
  ) {
    final personB = matchDetailsState.matchEntity?.personB;

    if (imagePickerState.picture == null || imagePickerState.picture!.isEmpty) {
      return 'Please upload a picture';
    }

    if (matchDetailsState.matchEntity?.relationshipType == null ||
        matchDetailsState.matchEntity!.relationshipType.isEmpty) {
      return 'Please select a relationship type';
    }

    if (personB?.name == null || personB!.name!.isEmpty) {
      return 'Please enter partner\'s name';
    }

    if (personB.birthDate == null || personB.birthDate!.isEmpty) {
      return 'Please enter partner\'s birth date';
    }

    if (personB.birthPlace == null || personB.birthPlace!.isEmpty) {
      return 'Please enter partner\'s birth place';
    }

    return null;
  }
}
