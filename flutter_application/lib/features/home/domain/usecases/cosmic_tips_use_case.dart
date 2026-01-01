import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class CosmicTipsUseCase extends UseCase<List<CosmicTipsEntity>, int> {
  final HomeRepository _homeRepository;

  CosmicTipsUseCase(this._homeRepository);
  @override
  Future<Either<Failure, List<CosmicTipsEntity>>> call({required int params}) {
    return _homeRepository.getCosmicTips(params);
  }
}
