part of 'theme_cubit.dart';

abstract class ThemeStates {}

class ThemeInitialState extends ThemeStates {}

class ThemeChangeThemeState extends ThemeStates {}

class ThemeLanguageLoadingState extends ThemeStates {}

class ThemeLanguageUpdatedState extends ThemeStates {}

class ThemeLanguageErrorState extends ThemeStates {
  final String error;
  ThemeLanguageErrorState(this.error);
}

class ThemeLanguageSuccessState extends ThemeStates {}
