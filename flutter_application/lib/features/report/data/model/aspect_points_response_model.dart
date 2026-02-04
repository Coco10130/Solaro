import 'package:flutter_application/features/report/domain/entity/aspects_points_response_entity.dart';

class AspectPointsResponseModel extends AspectsPointsResponseEntity {
  const AspectPointsResponseModel({
    required super.aspects,
    required super.calculatedPoints,
  });

  factory AspectPointsResponseModel.fromJson(Map<String, dynamic> json) {
    return AspectPointsResponseModel(
      aspects: (json['aspects'] as List)
          .map((e) => AspectsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      calculatedPoints: (json['calculated_points'] as List)
          .map((e) => CalculatedPointsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AspectsModel extends AspectsEntity {
  const AspectsModel({
    required super.aspect,
    required super.between,
    required super.description,
    required super.orb,
    required super.orbDisplay,
    required super.type,
  });

  factory AspectsModel.fromJson(Map<String, dynamic> json) {
    return AspectsModel(
      aspect: json['aspect'] as String,
      between: List<String>.from(json['between'] as List),
      description: json['description'] as String,
      orb: (json['orb'] as num).toDouble(),
      orbDisplay: json['orb_display'] as String,
      type: json['type'] as String,
    );
  }
}

class CalculatedPointsModel extends CalculatedPointsEntity {
  const CalculatedPointsModel({
    required super.degree,
    required super.label,
    required super.point,
    required super.sign,
  });

  factory CalculatedPointsModel.fromJson(Map<String, dynamic> json) {
    return CalculatedPointsModel(
      degree: json['degree'] as double,
      label: json['label'] as String,
      point: json['point'] as String,
      sign: json['sign'] as String,
    );
  }
}
