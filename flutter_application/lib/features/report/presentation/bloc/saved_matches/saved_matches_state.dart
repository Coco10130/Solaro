import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';

enum SavedMatchesStateStatus { initial, loading, success, failure }

class SavedMatchesState extends Equatable {
  final SavedMatchesStateStatus status;
  final String? errorMessage;
  final List<SavedMatchesResponseEntity>? matches;

  const SavedMatchesState({
    this.status = SavedMatchesStateStatus.initial,
    this.errorMessage,
    this.matches,
  });

  SavedMatchesState copyWith({
    SavedMatchesStateStatus? status,
    String? errorMessage,
    List<SavedMatchesResponseEntity>? matches,
  }) {
    return SavedMatchesState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      matches: matches ?? this.matches,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, matches];
}
