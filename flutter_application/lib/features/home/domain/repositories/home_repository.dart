import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
<<<<<<< HEAD
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';
=======
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
}
