import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  const SettingsState({
    required this.locale,
    required this.themeMode,
    required this.hasSelectedLanguage,
    required this.isReady,
  });

  const SettingsState.initial()
    : locale = const Locale('en'),
      themeMode = ThemeMode.light,
      hasSelectedLanguage = false,
      isReady = false;

  final Locale locale;
  final ThemeMode themeMode;
  final bool hasSelectedLanguage;
  final bool isReady;

  SettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    bool? hasSelectedLanguage,
    bool? isReady,
  }) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      hasSelectedLanguage: hasSelectedLanguage ?? this.hasSelectedLanguage,
      isReady: isReady ?? this.isReady,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    locale,
    themeMode,
    hasSelectedLanguage,
    isReady,
  ];
}
