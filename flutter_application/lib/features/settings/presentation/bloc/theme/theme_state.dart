import 'package:equatable/equatable.dart';

enum ThemeStateMode { light, dark, system }

enum ThemeStateStatus { initial, loading, success, error }

class ThemeState extends Equatable {
  final ThemeStateStatus status;
  final ThemeStateMode themeStateMode;

  const ThemeState({
    this.status = ThemeStateStatus.initial,
    this.themeStateMode = ThemeStateMode.system,
  });

  ThemeState copyWith({ThemeStateStatus? status, ThemeStateMode? themeStateMode}) {
    return ThemeState(
      status: status ?? this.status,
      themeStateMode: themeStateMode ?? this.themeStateMode,
    );
  }

  @override
  List<Object?> get props => [status, themeStateMode];
}
