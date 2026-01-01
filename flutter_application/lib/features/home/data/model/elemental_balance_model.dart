import 'package:flutter_application/features/home/domain/entity/elemental_balance_entity.dart';

class ElementalBalanceModel extends ElementalBalanceEntity {
  const ElementalBalanceModel({
    required super.element,
    required super.color,
    required super.percent,
  });

  factory ElementalBalanceModel.fromJson(Map<String, dynamic> json) {
    return ElementalBalanceModel(
      element: json['element'],
      percent: json['percent'],
      color: json['color'],
    );
  }
}
