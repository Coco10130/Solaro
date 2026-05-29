import 'package:equatable/equatable.dart';

class AskTheStarsEntity extends Equatable {
  final String? message;
  final String? timezone;

  const AskTheStarsEntity({required this.message, required this.timezone});

  @override
  List<Object?> get props => [message, timezone];
}
