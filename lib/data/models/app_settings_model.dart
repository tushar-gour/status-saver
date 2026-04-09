import '../../domain/entities/app_settings.dart';

class AppSettingsModel extends AppSettings {
  const AppSettingsModel({
    required super.localeCode,
    required super.isDarkMode,
    required super.hasSelectedLanguage,
  });

  factory AppSettingsModel.fromEntity(AppSettings entity) {
    return AppSettingsModel(
      localeCode: entity.localeCode,
      isDarkMode: entity.isDarkMode,
      hasSelectedLanguage: entity.hasSelectedLanguage,
    );
  }

  AppSettings toEntity() {
    return AppSettings(
      localeCode: localeCode,
      isDarkMode: isDarkMode,
      hasSelectedLanguage: hasSelectedLanguage,
    );
  }
}
