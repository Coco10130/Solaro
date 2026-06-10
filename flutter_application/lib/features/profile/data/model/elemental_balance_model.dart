import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';

class ElementalBalanceModel extends ElementalBalanceEntity {
  const ElementalBalanceModel({
    required super.air,
    required super.earth,
    required super.fire,
    required super.water,
  });

  factory ElementalBalanceModel.fromJson(Map<String, dynamic> json) {
    return ElementalBalanceModel(
      air: json['Air'],
      earth: json['Earth'],
      fire: json['Fire'],
      water: json['Water'],
    );
  }
}
