import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scaner/core/network/local/cache_helper.dart';
import 'package:scaner/core/utils/constants/translations.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeStates> {
  ThemeCubit() : super(ThemeInitialState());

  void init({bool isDark = false}) {
    _isDarkMode = isDark;
  }

  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void changeTheme({bool? fromShared}) {
    _isDarkMode = fromShared ?? !_isDarkMode;
    CacheHelper.saveData(key: 'isDark', value: _isDarkMode);
    emit(ThemeChangeThemeState());
  }

  bool _isArabicLang = false;
  TranslationModel? _translationModel;

  bool get isArabicLang => _isArabicLang;

  TranslationModel? get translationModel => _translationModel;

  Future<void> changeLanguage({
    required bool isArabic,
    required String translations,
  }) async {
    try {
      if (_isArabicLang == isArabic && _translationModel != null) {
        emit(ThemeLanguageUpdatedState());
        return;
      }
      emit(ThemeLanguageLoadingState());
      final model = TranslationModel.fromJson(json.decode(translations));
      _isArabicLang = isArabic;
      _translationModel = model;
      emit(ThemeLanguageUpdatedState());
    } catch (e) {
      emit(ThemeLanguageErrorState(e.toString()));
    }
  }

  Future<void> initializeLanguage({
    required bool isArabic,
    required String translations,
  }) async {
    try {
      _isArabicLang = isArabic;
      _translationModel = TranslationModel.fromJson(json.decode(translations));
      emit(ThemeLanguageSuccessState());
    } catch (e) {
      emit(ThemeLanguageErrorState(e.toString()));
    }
  }
}
