class AppSettings {
  const AppSettings({
    required this.localeCode,
    required this.isDarkMode,
    required this.hasSelectedLanguage,
  });

  final String localeCode;
  final bool isDarkMode;
  final bool hasSelectedLanguage;

  AppSettings copyWith({
    String? localeCode,
    bool? isDarkMode,
    bool? hasSelectedLanguage,
  }) {
    return AppSettings(
      localeCode: localeCode ?? this.localeCode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      hasSelectedLanguage: hasSelectedLanguage ?? this.hasSelectedLanguage,
    );
  }
}
