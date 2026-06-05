import '../../features/explore/data/datasource/remote/explore_remote_datasource.dart';
import '../../features/explore/data/repository/explore_repository_impl.dart';
import '../../features/explore/domain/repository/explore_repository.dart';
import '../../features/explore/domain/usecase/post_checkout_session_use_case.dart';
import '../../features/explore/presentation/bloc/checkout_session/checkout_session_bloc.dart';
import 'dependency_injection.dart';

void explore() {
  _exploreDataSource();
  _exploreRepositories();
  _exploreUseCase();
  _exploreBloc();
}

void _exploreDataSource() {
  getIt.registerLazySingleton<ExploreRemoteDataSource>(
    () => ExploreRemoteDataSource(apiClient: getIt()),
  );
}

void _exploreRepositories() {
  getIt.registerLazySingleton<ExploreRepository>(
    () => ExploreRepositoryImpl(exploreRemoteDataSource: getIt()),
  );
}

void _exploreUseCase() {
  getIt.registerLazySingleton<PostCheckoutSessionUseCase>(
    () => PostCheckoutSessionUseCase(getIt()),
  );
}

void _exploreBloc() {
  getIt.registerFactory<CheckoutSessionBloc>(
    () => CheckoutSessionBloc(postCheckoutSessionUseCase: getIt()),
  );
}
