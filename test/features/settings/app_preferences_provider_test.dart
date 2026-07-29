import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_anomaly_manager/features/settings/presentation/providers/app_preferences_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists dark theme and Arabic language', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(
      await container.read(appPreferencesProvider.future),
      isA<AppPreferences>()
          .having(
            (preferences) => preferences.themeMode,
            'theme',
            ThemeMode.light,
          )
          .having(
            (preferences) => preferences.language,
            'language',
            AppLanguage.french,
          ),
    );

    await container
        .read(appPreferencesProvider.notifier)
        .setThemeMode(ThemeMode.dark);
    await container
        .read(appPreferencesProvider.notifier)
        .setLanguage(AppLanguage.arabic);

    final storage = await SharedPreferences.getInstance();
    expect(storage.getString('app_theme_mode'), 'dark');
    expect(storage.getString('app_language'), 'ar');
  });
}
