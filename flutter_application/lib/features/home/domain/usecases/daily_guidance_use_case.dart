import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class DailyGuidanceUseCase extends UseCase<DailyGuidanceEntity, int> {
  final HomeRepository _homeRepository;

  DailyGuidanceUseCase(this._homeRepository);

  @override
  Future<Either<Failure, DailyGuidanceEntity>> call({required int params}) {
    return _homeRepository.fetchDailyGuidance(params);
  }
}
