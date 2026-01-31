import 'package:equatable/equatable.dart';

class PersonalNumberEntity extends Equatable {
  final int personalNumber;
  final String title;
  final String summary;

  const PersonalNumberEntity({
    required this.personalNumber,
    required this.title,
    required this.summary,
  });

  @override
  List<Object?> get props => [personalNumber, title, summary];
}
