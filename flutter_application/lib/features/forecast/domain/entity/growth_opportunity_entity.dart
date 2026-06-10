import 'package:equatable/equatable.dart';

class GrowthOpportunityEntity extends Equatable {
  final String title;
  final String message;
  final String date;

  const GrowthOpportunityEntity({
    required this.title,
    required this.message,
    required this.date,
  });

  @override
  List<Object?> get props => [title, message, date];
}
