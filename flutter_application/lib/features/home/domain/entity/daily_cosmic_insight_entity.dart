import 'package:equatable/equatable.dart';

class DailyCosmicInsightEntity extends Equatable {
  final String message;
  final List<String> tags;

  const DailyCosmicInsightEntity({required this.message, required this.tags});

  @override
  List<Object?> get props => [];
}
