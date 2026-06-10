import 'package:flutter_application/features/profile/domain/usecases/get_elemental_balance_use_case.dart';
import 'package:flutter_application/features/profile/presentation/bloc/elemental_balance/elemental_balance_bloc.dart';

import '../../core/network/api_client.dart';
import '../../features/profile/data/datasource/remote/profile_remote_datasource.dart';
import '../../features/profile/data/repository/profile_repository_impl.dart';
import '../../features/profile/domain/repository/profile_repository.dart';
import '../../features/profile/domain/usecases/get_house_placement_use_case.dart';
import '../../features/profile/domain/usecases/get_natal_chart_response_use_case.dart';
import '../../features/profile/presentation/bloc/house_placement/house_placement_bloc.dart';
import '../../features/profile/presentation/bloc/natal_chart/natal_chart_bloc.dart';
import 'dependency_injection.dart';

void profile() {
  _profileDataSource();
  _profileRepositories();
  _profileUseCase();
  _profileBloc();
}

void _profileDataSource() {
  getIt.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasource(apiClient: getIt<ApiClient>()),
  );
}

void _profileRepositories() {
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(profileRemoteDatasource: getIt()),
  );
}

void _profileUseCase() {
  getIt.registerLazySingleton<GetElementalBalanceUseCase>(
    () => GetElementalBalanceUseCase(getIt()),
  );
  getIt.registerLazySingleton<GetHousePlacementUseCase>(
    () => GetHousePlacementUseCase(getIt()),
  );
  getIt.registerLazySingleton<GetNatalChartResponseUseCase>(
    () => GetNatalChartResponseUseCase(getIt()),
  );
}

void _profileBloc() {
  getIt.registerFactory<ElementalBalanceBloc>(
    () => ElementalBalanceBloc(getElementalBalanceUseCase: getIt()),
  );
  getIt.registerFactory<HousePlacementBloc>(
    () => HousePlacementBloc(getHousePlacementUseCase: getIt()),
  );
  getIt.registerFactory<NatalChartBloc>(
    () => NatalChartBloc(getNatalChartResponseUseCase: getIt()),
  );
}
