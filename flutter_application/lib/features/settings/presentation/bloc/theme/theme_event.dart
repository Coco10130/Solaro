import 'theme_state.dart';

abstract class ThemeEvent {}

class ThemeStarted extends ThemeEvent {}

class ThemeChanged extends ThemeEvent {
  final ThemeStateMode themeStateMode;
  ThemeChanged({required this.themeStateMode});
}
