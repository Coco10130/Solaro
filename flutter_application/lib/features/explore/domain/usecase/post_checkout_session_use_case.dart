import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../repository/explore_repository.dart';

class PostCheckoutSessionUseCase extends UseCase<String, void> {
  final ExploreRepository _exploreRepository;

  PostCheckoutSessionUseCase(this._exploreRepository);

  @override
  Future<Either<Failure, String>> call({void params}) {
    return _exploreRepository.checkoutSession();
  }
}
