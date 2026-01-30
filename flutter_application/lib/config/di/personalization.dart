import 'package:flutter_application/config/di/dependency_injection.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';

void personalization() {
  _personalizationDataSource();
  _personalizationRepositories();
  _personalizationUseCase();
  _personalizationBloc();
}

void _personalizationDataSource() {}

void _personalizationRepositories() {}

void _personalizationUseCase() {}

void _personalizationBloc() {
  getIt.registerFactory<PersonalizationBloc>(() => PersonalizationBloc());
}
