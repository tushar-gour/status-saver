import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/app_constants.dart';
import '../../models/app_settings_model.dart';

class SettingsLocalDataSource {
  const SettingsLocalDataSource(this._prefs);

  final SharedPreferences _prefs;

  AppSettingsModel getSettings() {
    final String localeCode =
        _prefs.getString(AppConstants.prefLocaleCode) ?? 'en';
    final bool isDarkMode = _prefs.getBool(AppConstants.prefThemeMode) ?? false;
    final bool hasSelectedLanguage =
        _prefs.getBool(AppConstants.prefLanguageSelected) ?? false;

    return AppSettingsModel(
      localeCode: localeCode,
      isDarkMode: isDarkMode,
      hasSelectedLanguage: hasSelectedLanguage,
    );
  }

  Future<AppSettingsModel> saveLocale(
    String localeCode,
    bool markSelected,
  ) async {
    await _prefs.setString(AppConstants.prefLocaleCode, localeCode);
    if (markSelected) {
      await _prefs.setBool(AppConstants.prefLanguageSelected, true);
    }
    return getSettings();
  }

  Future<AppSettingsModel> toggleTheme() async {
    final bool current = _prefs.getBool(AppConstants.prefThemeMode) ?? false;
    await _prefs.setBool(AppConstants.prefThemeMode, !current);
    return getSettings();
  }
}
