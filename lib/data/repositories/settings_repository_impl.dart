import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local/settings_local_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._localDataSource);

  final SettingsLocalDataSource _localDataSource;

  @override
  Future<AppSettings> getSettings() async {
    return _localDataSource.getSettings().toEntity();
  }

  @override
  Future<AppSettings> updateLocale(
    String localeCode, {
    required bool markSelected,
  }) async {
    final model = await _localDataSource.saveLocale(localeCode, markSelected);
    return model.toEntity();
  }

  @override
  Future<AppSettings> toggleTheme() async {
    final model = await _localDataSource.toggleTheme();
    return model.toEntity();
  }
}
