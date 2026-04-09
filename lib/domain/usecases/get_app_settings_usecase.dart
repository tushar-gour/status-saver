import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

class GetAppSettingsUseCase {
  const GetAppSettingsUseCase(this._repository);

  final SettingsRepository _repository;

  Future<AppSettings> call() {
    return _repository.getSettings();
  }
}
