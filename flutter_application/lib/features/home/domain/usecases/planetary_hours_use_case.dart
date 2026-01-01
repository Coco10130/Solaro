import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class PlanetaryHoursUseCase extends UseCase<List<PlanetaryHoursEntity>, void> {
  final HomeRepository _homeRepository;

  PlanetaryHoursUseCase(this._homeRepository);

  @override
  Future<Either<Failure, List<PlanetaryHoursEntity>>> call({void params}) {
    return _homeRepository.fetchPlanetaryHours();
  }
}