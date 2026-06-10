import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/match/data/datasource/remote/match_remote_datasource.dart';
import 'package:flutter_application/features/match/data/repository/match_repository_impl.dart';
import 'package:flutter_application/features/match/domain/repository/match_repository.dart';
import 'package:flutter_application/features/match/domain/usecase/post_match_use_case.dart';
import 'package:flutter_application/features/match/presentation/bloc/match/match_bloc.dart';

import '../../features/match/domain/usecase/save_match_use_case.dart';

void match() {
  _matchDatasource();
  _matchRepository();
  _matchUseCase();
  _matchBloc();
}

void _matchDatasource() {
  getIt.registerLazySingleton<MatchRemoteDatasource>(
    () => MatchRemoteDatasource(apiClient: getIt()),
  );
}

void _matchRepository() {
  getIt.registerLazySingleton<MatchRepository>(
    () => MatchRepositoryImpl(
      matchRemoteDatasource: getIt<MatchRemoteDatasource>(),
    ),
  );
}

void _matchUseCase() {
  getIt.registerLazySingleton<PostMatchUseCase>(
    () => PostMatchUseCase(getIt<MatchRepository>()),
  );

  getIt.registerLazySingleton<SaveMatchUseCase>(
    () => SaveMatchUseCase(getIt<MatchRepository>()),
  );
}

void _matchBloc() {
  getIt.registerFactory<MatchBloc>(
    () => MatchBloc(
      postMatchUseCase: getIt<PostMatchUseCase>(),
      saveMatchUseCase: getIt<SaveMatchUseCase>(),
    ),
  );
}
