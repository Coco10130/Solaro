import '../../features/settings/data/datasource/remote/settings_remote_datasource.dart';
import '../../features/settings/data/repository/settings_repository_impl.dart';
import '../../features/settings/domain/repository/settings_repository.dart';
import '../../features/settings/domain/usecase/get_match_history_use_case.dart';
import '../../features/settings/presentation/bloc/match_history/match_history_bloc.dart';
import 'dependency_injection.dart';

void settings() {
  _settingsDataSource();
  _settingsRepositories();
  _settingsUseCase();
  _settingsBloc();
}

void _settingsDataSource() {
  getIt.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSource(apiClient: getIt()),
  );
}

void _settingsRepositories() {
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(getIt()),
  );
}

void _settingsUseCase() {
  getIt.registerLazySingleton<GetMatchHistoryUseCase>(
    () => GetMatchHistoryUseCase(getIt()),
  );
}

void _settingsBloc() {
  getIt.registerFactory<MatchHistoryBloc>(
    () => MatchHistoryBloc(getMatchHistoryUseCase: getIt()),
  );
}
