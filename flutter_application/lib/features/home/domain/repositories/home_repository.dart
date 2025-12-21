import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours();
  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight();
}
