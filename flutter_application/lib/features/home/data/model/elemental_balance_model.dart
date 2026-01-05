import 'package:flutter_application/features/home/domain/entities/elemental_balance_entity.dart';
import 'package:flutter_application/core/utils/color_util.dart';

class ElementalBalanceModel {
  final String element;
  final int percent;
  final String color;

  ElementalBalanceModel({
    required this.element,
    required this.percent,
    required this.color,
  });

  factory ElementalBalanceModel.fromJson(Map<String, dynamic> json) {
    return ElementalBalanceModel(
      element: json['element'],
      percent: json['percent'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'element': element, 'percent': percent, 'color': color};
  }

  ElementalBalanceEntity toEntity() {
    return ElementalBalanceEntity(
      element: element,
      color: ColorUtil.hexToColor(color),
      percent: percent,
    );
  }
}
