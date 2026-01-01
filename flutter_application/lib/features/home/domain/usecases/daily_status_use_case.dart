import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class DailyStatusUseCase extends UseCase<LunarInfoEntity, int> {
  final HomeRepository _homeRepository;

  DailyStatusUseCase(this._homeRepository);

  @override
  Future<Either<Failure, LunarInfoEntity>> call({required int params}) {
    return _homeRepository.getDailyStatus(params);
  }
}
