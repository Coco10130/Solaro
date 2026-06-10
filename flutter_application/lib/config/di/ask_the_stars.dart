import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/features/ask_the_stars/data/datasource/remote/ask_the_stars_remote_datasource.dart';
import 'package:flutter_application/features/ask_the_stars/data/repository/ask_the_stars_repository_impl.dart';
import 'package:flutter_application/features/ask_the_stars/domain/repository/ask_the_stars_repository.dart';
import 'package:flutter_application/features/ask_the_stars/domain/usecase/get_history_use_case.dart';
import 'package:flutter_application/features/ask_the_stars/domain/usecase/send_message_use_case.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/bloc/get_history/get_history_bloc.dart';
import 'package:flutter_application/features/ask_the_stars/presentation/bloc/send_message/send_message_bloc.dart';

void askTheStars() {
  _askTheStarsDataSources();
  _askTheStarsRepositories();
  _askTheStarsUseCases();
  _askTheStarsBlocs();
}

void _askTheStarsDataSources() {
  getIt.registerLazySingleton<AskTheStarsRemoteDatasource>(
    () => AskTheStarsRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _askTheStarsRepositories() {
  getIt.registerLazySingleton<AskTheStarsRepository>(
    () => AskTheStarsRepositoryImpl(
      askTheStarsRemoteDatasource: getIt<AskTheStarsRemoteDatasource>(),
    ),
  );
}

void _askTheStarsUseCases() {
  getIt.registerLazySingleton<SendMessageUseCase>(
    () => SendMessageUseCase(getIt<AskTheStarsRepository>()),
  );
  getIt.registerLazySingleton<GetHistoryUseCase>(
    () => GetHistoryUseCase(getIt<AskTheStarsRepository>()),
  );
}

void _askTheStarsBlocs() {
  getIt.registerFactory<SendMessageBloc>(
    () => SendMessageBloc(sendMessageUseCase: getIt<SendMessageUseCase>()),
  );
  getIt.registerFactory<GetHistoryBloc>(
    () => GetHistoryBloc(getHistoryUseCase: getIt<GetHistoryUseCase>()),
  );
}
