import 'package:flutter_application/features/forecast/domain/entity/growth_opportunity_entity.dart';

class GrowthOpportunityModel extends GrowthOpportunityEntity {
  const GrowthOpportunityModel({
    required super.title,
    required super.message,
    required super.date,
  });

  factory GrowthOpportunityModel.fromJson(Map<String, dynamic> json) {
    return GrowthOpportunityModel(
      title: json['title'] as String,
      message: json['message'] as String,
      date: json['date'] as String,
    );
  }
}
