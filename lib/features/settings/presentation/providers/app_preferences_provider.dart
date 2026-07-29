import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  french('fr'),
  english('en'),
  arabic('ar');

  const AppLanguage(this.code);

  final String code;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (language) => language.code == code,
      orElse: () => AppLanguage.french,
    );
  }
}

class AppPreferences {
  const AppPreferences({required this.themeMode, required this.language});

  static const defaults = AppPreferences(
    themeMode: ThemeMode.light,
    language: AppLanguage.french,
  );

  final ThemeMode themeMode;
  final AppLanguage language;

  AppPreferences copyWith({ThemeMode? themeMode, AppLanguage? language}) {
    return AppPreferences(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }
}

class AppPreferencesController extends AsyncNotifier<AppPreferences> {
  static const _themeKey = 'app_theme_mode';
  static const _languageKey = 'app_language';

  @override
  Future<AppPreferences> build() async {
    final storage = await SharedPreferences.getInstance();
    return AppPreferences(
      themeMode: _themeModeFromName(storage.getString(_themeKey)),
      language: AppLanguage.fromCode(storage.getString(_languageKey)),
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final current = state.valueOrNull ?? AppPreferences.defaults;
    state = AsyncData(current.copyWith(themeMode: mode));
    final storage = await SharedPreferences.getInstance();
    await storage.setString(_themeKey, mode.name);
  }

  Future<void> setLanguage(AppLanguage language) async {
    final current = state.valueOrNull ?? AppPreferences.defaults;
    state = AsyncData(current.copyWith(language: language));
    final storage = await SharedPreferences.getInstance();
    await storage.setString(_languageKey, language.code);
  }

  ThemeMode _themeModeFromName(String? name) {
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == name,
      orElse: () => ThemeMode.light,
    );
  }
}

final appPreferencesProvider =
    AsyncNotifierProvider<AppPreferencesController, AppPreferences>(
      AppPreferencesController.new,
    );
