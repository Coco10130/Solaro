import 'package:equatable/equatable.dart';

class DailyGuidanceEntity extends Equatable {
  final List<String> dos;
  final List<String> donts;

  const DailyGuidanceEntity({required this.dos, required this.donts});

  factory DailyGuidanceEntity.fallback() {
    return DailyGuidanceEntity(dos: ['Loading...'], donts: ['Loading...']);
  }

  @override
  List<Object?> get props => [dos, donts];
}
