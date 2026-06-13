import 'package:dartz/dartz.dart';
import 'package:flutter_application/features/settings/data/datasource/remote/settings_remote_datasource.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/repository_request.dart';
import '../../domain/repository/settings_repository.dart';
import '../model/match_history_response_model.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsRemoteDataSource settingsRemoteDataSource;

  SettingsRepositoryImpl(this.settingsRemoteDataSource);

  @override
  Future<Either<Failure, List<MatchHistoryResponseModel>>> getMatchHistory() {
    return repoRequest(() => settingsRemoteDataSource.getMatchHistory());
  }
}
