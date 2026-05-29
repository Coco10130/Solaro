import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_response_entity.dart';

enum SendMessageStateStatus { initial, loading, success, failure }

class SendMessageState extends Equatable {
  final SendMessageStateStatus? status;
  final String? errorMessage;
  final AskTheStarsResponseEntity? response;

  const SendMessageState({
    required this.status,
    this.errorMessage,
    this.response,
  });

  SendMessageState copyWith({
    SendMessageStateStatus? status,
    String? errorMessage,
    AskTheStarsResponseEntity? response,
  }) {
    return SendMessageState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      response: response ?? this.response,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, response];
}
