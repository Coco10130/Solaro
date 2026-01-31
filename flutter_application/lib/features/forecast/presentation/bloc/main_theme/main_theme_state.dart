import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/forecast/domain/entity/main_theme_entity.dart';

enum MainThemeStateStatus { initial, loading, success, error }

class MainThemeState extends Equatable {
  final MainThemeStateStatus status;
  final String? errorMessage;
  final MainThemeEntity? mainThemeEntity;

  const MainThemeState({
    this.status = MainThemeStateStatus.initial,
    this.errorMessage,
    this.mainThemeEntity,
  });

  MainThemeState copyWith({
    MainThemeStateStatus? status,
    String? errorMessage,
    MainThemeEntity? mainThemeEntity,
  }) {
    return MainThemeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      mainThemeEntity: mainThemeEntity ?? this.mainThemeEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, mainThemeEntity];
}
