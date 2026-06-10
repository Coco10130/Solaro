import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/daily_affirmation_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class GetDailyAffirmationUseCase extends UseCase<DailyAffirmationEntity, void> {
  final HomeRepository _homeRepository;

  GetDailyAffirmationUseCase(this._homeRepository);

  @override
  Future<Either<Failure, DailyAffirmationEntity>> call({void params}) {
    return _homeRepository.getDailyAffirmation();
  }
}
