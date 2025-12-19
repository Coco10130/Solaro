import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';

class HomeUseCases {
  final HomeRepository homeRepository;

  HomeUseCases({required this.homeRepository});

  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() async {
    return await homeRepository.getNatalSummary();
  }
}
