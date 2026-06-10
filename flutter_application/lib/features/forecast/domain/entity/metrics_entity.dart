import 'package:equatable/equatable.dart';

class MetricsEntity extends Equatable {
  final int lifePath;
  final int destiny;
  final int soulUrge;
  final int personality;
  final int maturity;
  final int balance;
  final String activeRetrograde;

  const MetricsEntity({
    required this.lifePath,
    required this.destiny,
    required this.soulUrge,
    required this.personality,
    required this.maturity,
    required this.balance,
    required this.activeRetrograde,
  });

  @override
  List<Object?> get props => [
    lifePath,
    destiny,
    soulUrge,
    personality,
    maturity,
    balance,
    activeRetrograde,
  ];
}
