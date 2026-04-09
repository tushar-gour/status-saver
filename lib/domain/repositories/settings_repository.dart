import '../entities/app_settings.dart';

abstract interface class SettingsRepository {
  Future<AppSettings> getSettings();

  Future<AppSettings> updateLocale(
    String localeCode, {
    required bool markSelected,
  });

  Future<AppSettings> toggleTheme();
}
