import 'package:equatable/equatable.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class SettingsStarted extends SettingsEvent {
  const SettingsStarted();
}

class LocaleChanged extends SettingsEvent {
  const LocaleChanged(this.localeCode, {this.markSelected = true});

  final String localeCode;
  final bool markSelected;

  @override
  List<Object?> get props => <Object?>[localeCode, markSelected];
}

class ThemeToggled extends SettingsEvent {
  const ThemeToggled();
}
