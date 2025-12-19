import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
}
