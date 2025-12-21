import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';

class HomeUseCases {
  final HomeRepository homeRepository;

  HomeUseCases({required this.homeRepository});

  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() {
    return homeRepository.getNatalSummary();
  }

  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours() {
    return homeRepository.fetchPlanetaryHours();
  }

  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight() {
    return homeRepository.fetchElementalInsight();
  }
}
