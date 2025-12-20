import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
<<<<<<< HEAD
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';
=======
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da

class HomeUseCases {
  final HomeRepository homeRepository;

  HomeUseCases({required this.homeRepository});

<<<<<<< HEAD
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() {
    return homeRepository.getNatalSummary();
=======
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() async {
    return await homeRepository.getNatalSummary();
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
  }
}
