import 'package:flutter_application/features/match/domain/entity/partner_details_entity.dart';

class PartnerDetailsModel extends PartnerDetailsEntity {
  const PartnerDetailsModel({
    super.name,
    super.birthDate,
    super.birthTime,
    super.lon,
    super.lat,
    super.timezone,
  });

  factory PartnerDetailsModel.fromJson(Map<String, dynamic> json) {
    return PartnerDetailsModel(
      name: json['name'] as String?,
      birthDate: json['birthDate'] as String?,
      birthTime: json['birthTime'] as String?,
      lon: (json['lon'] as num?)?.toDouble(),
      lat: (json['lat'] as num?)?.toDouble(),
      timezone: json['timezone'] as String?,
    );
  }

  factory PartnerDetailsModel.fromEntity(PartnerDetailsEntity entity) {
    return PartnerDetailsModel(
      name: entity.name,
      birthDate: entity.birthDate,
      birthTime: entity.birthTime,
      lon: entity.lon,
      lat: entity.lat,
      timezone: entity.timezone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'birthDay': birthDate,
      'birthTime': birthTime,
      'lon': lon,
      'lat': lat,
      'timezone': timezone,
    };
  }
}
