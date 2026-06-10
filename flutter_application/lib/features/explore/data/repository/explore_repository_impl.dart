import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/utils/repository_request.dart';
import '../../domain/repository/explore_repository.dart';
import '../datasource/remote/explore_remote_datasource.dart';

class ExploreRepositoryImpl implements ExploreRepository {
  final ExploreRemoteDataSource exploreRemoteDataSource;

  ExploreRepositoryImpl({required this.exploreRemoteDataSource});

  @override
  Future<Either<Failure, String>> checkoutSession() {
    return repoRequest(() => exploreRemoteDataSource.checkoutSession());
  }
}
