import 'package:flutter_application/features/report/domain/entity/ascendant_response_entity.dart';

class AscendantResponseModel extends AscendantResponseEntity {
  const AscendantResponseModel({
    required super.ascendant,
    required super.houses,
  });

  factory AscendantResponseModel.fromJson(Map<String, dynamic> json) {
    return AscendantResponseModel(
      ascendant: AscendantModel.fromJson(json['ascendant']),
      houses: (json['houses'] as List)
          .map((houseJson) => HousesModel.fromJson(houseJson))
          .toList(),
    );
  }
}

class AscendantModel extends AscendantEntity {
  const AscendantModel({
    required super.sign,
    required super.ascendantDegree,
    required super.label,
  });

  factory AscendantModel.fromJson(Map<String, dynamic> json) {
    return AscendantModel(
      sign: json['sign'],
      ascendantDegree: json['ascendantDegree'],
      label: json['label'],
    );
  }
}

class HousesModel extends HousesEntity {
  const HousesModel({
    required super.number,
    required super.roman,
    required super.sign,
    required super.ascendantDegree,
  });

  factory HousesModel.fromJson(Map<String, dynamic> json) {
    return HousesModel(
      number: json['number'],
      roman: json['roman'],
      sign: json['sign'],
      ascendantDegree: json['ascendantDegree'],
    );
  }
}
