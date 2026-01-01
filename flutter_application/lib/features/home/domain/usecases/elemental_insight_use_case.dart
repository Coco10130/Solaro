import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class ElementalInsightUseCase extends UseCase<ElementalInsightEntity, int> {
  final HomeRepository _homeRepository;

  ElementalInsightUseCase(this._homeRepository);

  @override
  Future<Either<Failure, ElementalInsightEntity>> call({required int params}) {
    return _homeRepository.getElementalInsight(params);
  }
}
