import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';
import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';
import 'package:flutter_application/features/profile/domain/entity/natal_chart_response_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ElementalBalanceEntity>> getElementalBalance();
  Future<Either<Failure, List<HousePlacementEntity>>> getHousePlacement();
  Future<Either<Failure, NatalChartResponseEntity>> getNatalChart();
}
