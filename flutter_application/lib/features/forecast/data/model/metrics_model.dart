import '../../domain/entity/metrics_entity.dart';

class MetricsModel extends MetricsEntity {
  const MetricsModel({
    required super.lifePath,
    required super.destiny,
    required super.soulUrge,
    required super.personality,
    required super.maturity,
    required super.balance,
  });

  factory MetricsModel.fromJson(Map<String, dynamic> json) {
    return MetricsModel(
      lifePath: json['life_path'] as int,
      destiny: json['destiny'] as int,
      soulUrge: json['soul_urge'] as int,
      personality: json['personality'] as int,
      maturity: json['maturity'] as int,
      balance: json['balance'] as int,
    );
  }
}
