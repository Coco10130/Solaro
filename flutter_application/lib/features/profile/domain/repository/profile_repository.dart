import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ElementalBalanceEntity>> getElementalBalance();
}