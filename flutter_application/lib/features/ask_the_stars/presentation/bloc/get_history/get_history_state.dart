import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/history_entity.dart';

enum GetHistoryStateStatus { initial, loading, success, failure }

class GetHistoryState extends Equatable {
  final GetHistoryStateStatus? status;
  final String? errorMessage;
  final List<HistoryEntity>? entity;

  const GetHistoryState({required this.status, this.errorMessage, this.entity});

  GetHistoryState copyWith({
    GetHistoryStateStatus? status,
    String? errorMessage,
    List<HistoryEntity>? entity,
  }) {
    return GetHistoryState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity];
}
