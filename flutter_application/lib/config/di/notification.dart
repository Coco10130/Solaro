import 'package:flutter_application/features/notification/domain/usecase/put_mark_all_as_read_use_case.dart';

import '../../core/network/api_client.dart';
import '../../features/notification/data/datasource/remote/notification_remote_datasource.dart';
import '../../features/notification/data/repository/notification_repository_impl.dart';
import '../../features/notification/domain/repository/notification_repository.dart';
import '../../features/notification/domain/usecase/get_notification_use_case.dart';
import '../../features/notification/domain/usecase/get_unread_count_use_case.dart';
import '../../features/notification/domain/usecase/put_mark_as_read_use_case.dart';
import '../../features/notification/presentation/bloc/notification/notification_bloc.dart';
import 'dependency_injection.dart';

void notification() {
  _notificationDataSource();
  _notificationRepositories();
  _notificationUseCase();
  _notificationBloc();
}

void _notificationDataSource() {
  getIt.registerLazySingleton<NotificationRemoteDatasource>(
    () => NotificationRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _notificationRepositories() {
  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(notificationRemoteDataSource: getIt()),
  );
}

void _notificationUseCase() {
  getIt.registerLazySingleton<GetNotificationUseCase>(
    () => GetNotificationUseCase(getIt()),
  );
  getIt.registerLazySingleton<GetUnreadCountUseCase>(
    () => GetUnreadCountUseCase(getIt()),
  );
  getIt.registerLazySingleton<PutMarkAllAsReadUseCase>(
    () => PutMarkAllAsReadUseCase(getIt()),
  );
  getIt.registerLazySingleton<PutMarkAsReadUseCase>(
    () => PutMarkAsReadUseCase(getIt()),
  );
}

void _notificationBloc() {
  getIt.registerFactory<NotificationBloc>(
    () => NotificationBloc(
      getNotificationUseCase: getIt(),
      getUnreadCountUseCase: getIt(),
      putMarkAllAsReadUseCase: getIt(),
      putMarkAsReadUseCase: getIt(),
    ),
  );
}
