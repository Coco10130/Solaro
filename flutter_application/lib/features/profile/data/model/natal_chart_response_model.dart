import 'package:flutter_application/features/profile/domain/entity/natal_chart_response_entity.dart';

class NatalChartResponseModel extends NatalChartResponseEntity {
  const NatalChartResponseModel({
    required super.bigThree,
    required super.label,
  });

  factory NatalChartResponseModel.fromJson(Map<String, dynamic> json) {
    return NatalChartResponseModel(
      label: LabelModel.fromJson(json['label']),
      bigThree: BigThreeModel.fromJson(json['big_three']),
    );
  }
}

class LabelModel extends LabelEntity {
  const LabelModel({required super.sunSign, required super.dominantElement});

  factory LabelModel.fromJson(Map<String, dynamic> json) {
    return LabelModel(
      sunSign: json['sun_sign'],
      dominantElement: json['dominant_element'],
    );
  }
}

class BigThreeModel extends BigThreeEntity {
  const BigThreeModel({
    required super.sun,
    required super.moon,
    required super.rising,
  });

  factory BigThreeModel.fromJson(Map<String, dynamic> json) {
    return BigThreeModel(
      sun: json['sun'],
      moon: json['moon'],
      rising: json['rising'],
    );
  }
}
