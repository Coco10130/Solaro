import 'package:flutter/material.dart';
import 'package:flutter_application/core/presentation/ui/snackbar.dart';

import '../bloc/personalization/personalization_state.dart';

class PersonalizationValidator {
  /// Validates user info page (page 0)
  static ValidationResult validateUserInfo(PersonalizationState state) {
    // Check username
    if (state.username == null || state.username!.trim().isEmpty) {
      return ValidationResult.error('Please enter your username');
    }

    // Username length check
    if (state.username!.trim().length < 3) {
      return ValidationResult.error('Username must be at least 3 characters');
    }

    // Check date of birth
    if (state.dateOfBirth == null || state.dateOfBirth!.trim().isEmpty) {
      return ValidationResult.error('Please select your date of birth');
    }

    // Time of birth is optional
    // Uncomment if you want to make it required:
    // if (state.timeOfBirth == null || state.timeOfBirth!.trim().isEmpty) {
    //   return ValidationResult.error('Please select your time of birth');
    // }

    // Check place of birth
    if (state.placeOfBirth == null || state.placeOfBirth!.trim().isEmpty) {
      return ValidationResult.error('Please select your place of birth');
    }

    // Check if coordinates are present (optional but recommended)
    if (state.lat == null || state.lon == null) {
      return ValidationResult.error(
        'Please select a valid place from the list',
      );
    }

    // Check gender
    if (state.gender == null || state.gender!.trim().isEmpty) {
      return ValidationResult.error('Please select your gender');
    }

    return ValidationResult.success();
  }

  /// Validates goals page (page 1)
  static ValidationResult validateGoals(PersonalizationState state) {
    // Check if at least one goal is selected
    if (state.goals.isEmpty && state.interests.isEmpty) {
      return ValidationResult.error(
        'Please select at least one area of guidance',
      );
    }

    return ValidationResult.success();
  }

  /// Validates all pages
  static ValidationResult validateAll(PersonalizationState state) {
    // Validate user info
    final userInfoResult = validateUserInfo(state);
    if (!userInfoResult.isValid) {
      return userInfoResult;
    }

    // Validate goals
    final goalsResult = validateGoals(state);
    if (!goalsResult.isValid) {
      return goalsResult;
    }

    return ValidationResult.success();
  }

  /// Shows validation error as a SnackBar
  static void showValidationError(BuildContext context, String message) {
    snackBar(context, message, type: SnackbarType.error);
  }

  /// Shows success message
  static void showSuccess(BuildContext context, String message) {
    snackBar(context, message, type: SnackbarType.success);
  }
}

/// Validation result class
class ValidationResult {
  final bool isValid;
  final String? errorMessage;

  const ValidationResult._({required this.isValid, this.errorMessage});

  factory ValidationResult.success() {
    return const ValidationResult._(isValid: true);
  }

  factory ValidationResult.error(String message) {
    return ValidationResult._(isValid: false, errorMessage: message);
  }
}
