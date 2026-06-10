import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/transit_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class GetTransitUseCase extends UseCase<List<TransitEntity>, void> {
  final HomeRepository _homeRepository;

  GetTransitUseCase(this._homeRepository);

  @override
  Future<Either<Failure, List<TransitEntity>>> call({void params}) {
    return _homeRepository.getTransit();
  }
}
