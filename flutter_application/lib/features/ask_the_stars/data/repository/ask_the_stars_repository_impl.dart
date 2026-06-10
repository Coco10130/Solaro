import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/repository_request.dart';
import '../../domain/entity/ask_the_stars_entity.dart';
import '../../domain/repository/ask_the_stars_repository.dart';
import '../datasource/remote/ask_the_stars_remote_datasource.dart';
import '../model/ask_the_stars_model.dart';
import '../model/ask_the_stars_response_model.dart';
import '../model/history_model.dart';

class AskTheStarsRepositoryImpl implements AskTheStarsRepository {
  final AskTheStarsRemoteDatasource askTheStarsRemoteDatasource;

  AskTheStarsRepositoryImpl({required this.askTheStarsRemoteDatasource});

  @override
  Future<Either<Failure, AskTheStarsResponseModel>> sendMessage(
    AskTheStarsEntity request,
  ) async {
    final model = AskTheStarsModel.fromEntity(request);
    return repoRequest(() => askTheStarsRemoteDatasource.sendMessage(model));
  }

  @override
  Future<Either<Failure, List<HistoryModel>>> getHistory() {
    return repoRequest(() => askTheStarsRemoteDatasource.getHistory());
  }
}
