import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/match/data/model/match_model.dart';
import 'package:flutter_application/features/match/data/model/match_response_model.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/domain/repository/match_repository.dart';

import '../datasource/remote/match_remote_datasource.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDatasource matchRemoteDatasource;

  MatchRepositoryImpl({required this.matchRemoteDatasource});

  @override
  Future<Either<Failure, MatchResponseModel>> postMatch(MatchEntity request) {
    final model = MatchModel.fromEntity(request);
    return repoRequest(() => matchRemoteDatasource.postMatch(model));
  }

  @override
  Future<Either<Failure, void>> saveMatch(String id) {
    return repoRequest(() => matchRemoteDatasource.saveMatch(id));
  }
}
