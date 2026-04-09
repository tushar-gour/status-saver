import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/local/settings_local_data_source.dart';
import '../../data/datasources/local/status_local_data_source.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/status_repository_impl.dart';
import '../../domain/usecases/delete_saved_status_usecase.dart';
import '../../domain/usecases/get_app_settings_usecase.dart';
import '../../domain/usecases/get_recent_saved_usecase.dart';
import '../../domain/usecases/get_statuses_usecase.dart';
import '../../domain/usecases/save_status_usecase.dart';
import '../../domain/usecases/select_status_folder_usecase.dart';
import '../../domain/usecases/set_whatsapp_status_usecase.dart';
import '../../domain/usecases/share_status_usecase.dart';
import '../../domain/usecases/toggle_theme_usecase.dart';
import '../../domain/usecases/update_locale_usecase.dart';
import '../services/media_scanner_service.dart';
import '../services/permission_service.dart';
import '../services/saf_service.dart';
import '../services/share_service.dart';
import '../services/whatsapp_intent_service.dart';

class AppDependencies {
  const AppDependencies._({
    required this.permissionService,
    required this.getAppSettingsUseCase,
    required this.updateLocaleUseCase,
    required this.toggleThemeUseCase,
    required this.getStatusesUseCase,
    required this.getRecentSavedUseCase,
    required this.saveStatusUseCase,
    required this.deleteSavedStatusUseCase,
    required this.shareStatusUseCase,
    required this.setWhatsAppStatusUseCase,
    required this.selectStatusFolderUseCase,
  });

  final PermissionService permissionService;

  final GetAppSettingsUseCase getAppSettingsUseCase;
  final UpdateLocaleUseCase updateLocaleUseCase;
  final ToggleThemeUseCase toggleThemeUseCase;

  final GetStatusesUseCase getStatusesUseCase;
  final GetRecentSavedUseCase getRecentSavedUseCase;
  final SaveStatusUseCase saveStatusUseCase;
  final DeleteSavedStatusUseCase deleteSavedStatusUseCase;
  final ShareStatusUseCase shareStatusUseCase;
  final SetWhatsAppStatusUseCase setWhatsAppStatusUseCase;
  final SelectStatusFolderUseCase selectStatusFolderUseCase;

  static Future<AppDependencies> initialize() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final SettingsLocalDataSource settingsLocalDataSource =
        SettingsLocalDataSource(prefs);
    final StatusLocalDataSource statusLocalDataSource = StatusLocalDataSource(
      prefs,
    );

    final settingsRepository = SettingsRepositoryImpl(settingsLocalDataSource);
    final statusRepository = StatusRepositoryImpl(
      localDataSource: statusLocalDataSource,
      shareService: const ShareService(),
      whatsappIntentService: const WhatsappIntentService(),
      mediaScannerService: const MediaScannerService(),
      safService: const SafService(),
    );

    return AppDependencies._(
      permissionService: PermissionService(
        deviceInfoPlugin: DeviceInfoPlugin(),
      ),
      getAppSettingsUseCase: GetAppSettingsUseCase(settingsRepository),
      updateLocaleUseCase: UpdateLocaleUseCase(settingsRepository),
      toggleThemeUseCase: ToggleThemeUseCase(settingsRepository),
      getStatusesUseCase: GetStatusesUseCase(statusRepository),
      getRecentSavedUseCase: GetRecentSavedUseCase(statusRepository),
      saveStatusUseCase: SaveStatusUseCase(statusRepository),
      deleteSavedStatusUseCase: DeleteSavedStatusUseCase(statusRepository),
      shareStatusUseCase: ShareStatusUseCase(statusRepository),
      setWhatsAppStatusUseCase: SetWhatsAppStatusUseCase(statusRepository),
      selectStatusFolderUseCase: SelectStatusFolderUseCase(statusRepository),
    );
  }
}
