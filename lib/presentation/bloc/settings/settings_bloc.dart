import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_app_settings_usecase.dart';
import '../../../domain/usecases/toggle_theme_usecase.dart';
import '../../../domain/usecases/update_locale_usecase.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required GetAppSettingsUseCase getAppSettingsUseCase,
    required UpdateLocaleUseCase updateLocaleUseCase,
    required ToggleThemeUseCase toggleThemeUseCase,
  }) : _getAppSettingsUseCase = getAppSettingsUseCase,
       _updateLocaleUseCase = updateLocaleUseCase,
       _toggleThemeUseCase = toggleThemeUseCase,
       super(const SettingsState.initial()) {
    on<SettingsStarted>(_onSettingsStarted);
    on<LocaleChanged>(_onLocaleChanged);
    on<ThemeToggled>(_onThemeToggled);
  }

  final GetAppSettingsUseCase _getAppSettingsUseCase;
  final UpdateLocaleUseCase _updateLocaleUseCase;
  final ToggleThemeUseCase _toggleThemeUseCase;

  Future<void> _onSettingsStarted(
    SettingsStarted event,
    Emitter<SettingsState> emit,
  ) async {
    final settings = await _getAppSettingsUseCase();
    emit(
      state.copyWith(
        locale: Locale(settings.localeCode),
        themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        hasSelectedLanguage: settings.hasSelectedLanguage,
        isReady: true,
      ),
    );
  }

  Future<void> _onLocaleChanged(
    LocaleChanged event,
    Emitter<SettingsState> emit,
  ) async {
    final settings = await _updateLocaleUseCase(
      event.localeCode,
      markSelected: event.markSelected,
    );

    emit(
      state.copyWith(
        locale: Locale(settings.localeCode),
        hasSelectedLanguage: settings.hasSelectedLanguage,
      ),
    );
  }

  Future<void> _onThemeToggled(
    ThemeToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final settings = await _toggleThemeUseCase();

    emit(
      state.copyWith(
        themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      ),
    );
  }
}
