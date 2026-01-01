import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_info_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class PlanetaryHoursInfoUseCase
    extends UseCase<PlanetaryHoursInfoEntity, String> {
  final HomeRepository _homeRepository;

  PlanetaryHoursInfoUseCase(this._homeRepository);

  @override
  Future<Either<Failure, PlanetaryHoursInfoEntity>> call({
    required String params,
  }) {
    return _homeRepository.fetchPlanetaryHoursInfo(params);
  }
}
