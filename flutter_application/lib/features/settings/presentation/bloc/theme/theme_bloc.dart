import 'package:bloc/bloc.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final _storage = SecureStorage();

  ThemeBloc() : super(const ThemeState()) {
    on<ThemeStarted>(_onStarted);
    on<ThemeChanged>(_themeChanged);
  }

  Future<void> _onStarted(ThemeStarted event, Emitter<ThemeState> emit) async {
    final saved = await _storage.getTheme();

    final themeMode = switch (saved) {
      'light' => ThemeStateMode.light,
      'dark' => ThemeStateMode.dark,
      _ => ThemeStateMode.system,
    };

    emit(state.copyWith(themeStateMode: themeMode));
  }

  Future<void> _themeChanged(
    ThemeChanged event,
    Emitter<ThemeState> emit,
  ) async {
    await _storage.saveTheme(event.themeStateMode.name);
    emit(state.copyWith(themeStateMode: event.themeStateMode));
  }
}
