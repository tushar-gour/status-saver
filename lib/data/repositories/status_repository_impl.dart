import '../../core/services/media_scanner_service.dart';
import '../../core/services/share_service.dart';
import '../../core/services/whatsapp_intent_service.dart';
import '../../domain/entities/action_result.dart';
import '../../domain/entities/status_media.dart';
import '../../domain/repositories/status_repository.dart';
import '../datasources/local/saved_status_local_data_source.dart';
import '../datasources/local/status_local_data_source.dart';
import '../models/local_action_result.dart';

class StatusRepositoryImpl implements StatusRepository {
  const StatusRepositoryImpl({
    required StatusLocalDataSource statusLocalDataSource,
    required SavedStatusLocalDataSource savedStatusLocalDataSource,
    required ShareService shareService,
    required WhatsappIntentService whatsappIntentService,
    required MediaScannerService mediaScannerService,
  }) : _statusLocalDataSource = statusLocalDataSource,
       _savedStatusLocalDataSource = savedStatusLocalDataSource,
       _shareService = shareService,
       _whatsappIntentService = whatsappIntentService,
       _mediaScannerService = mediaScannerService;

  final StatusLocalDataSource _statusLocalDataSource;
  final SavedStatusLocalDataSource _savedStatusLocalDataSource;
  final ShareService _shareService;
  final WhatsappIntentService _whatsappIntentService;
  final MediaScannerService _mediaScannerService;

  @override
  Future<List<StatusMedia>> getStatuses() async {
    final Set<String> savedFileNames = await _savedStatusLocalDataSource
        .getSavedFileNames();
    final models = await _statusLocalDataSource.fetchStatuses(
      savedFileNames: savedFileNames,
    );
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<StatusMedia>> getRecentSavedStatuses() async {
    final models = await _savedStatusLocalDataSource.fetchRecentSaved();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ActionResult> saveStatus(StatusMedia media) async {
    final LocalActionResult result;
    try {
      result = await _savedStatusLocalDataSource.save(media);
    } catch (_) {
      return const ActionResult(success: false, message: 'save_failed');
    }

    if (!result.success) {
      return const ActionResult(success: false, message: 'save_failed');
    }

    if (result.path != null) {
      await _scanSavedFile(result.path!);
    }

    return ActionResult(
      success: true,
      alreadyExists: result.alreadyExists,
      savedPath: result.path,
      message: result.alreadyExists ? 'already_saved' : 'saved_success',
    );
  }

  @override
  Future<ActionResult> shareStatus(StatusMedia media) async {
    try {
      await _shareService.shareMedia(
        path: media.path,
        mediaType: media.mediaType,
      );
      return const ActionResult(success: true, message: 'shared');
    } catch (_) {
      return const ActionResult(success: false, message: 'share_failed');
    }
  }

  @override
  Future<ActionResult> setAsWhatsAppStatus(StatusMedia media) async {
    try {
      final bool opened = await _whatsappIntentService.shareToWhatsApp(
        filePath: media.path,
        mediaType: media.mediaType,
      );

      if (opened) {
        return const ActionResult(success: true, message: 'whatsapp_opened');
      }

      await _shareService.shareMedia(
        path: media.path,
        mediaType: media.mediaType,
      );
      return const ActionResult(success: true, message: 'shared');
    } catch (_) {
      return const ActionResult(success: false, message: 'share_failed');
    }
  }

  @override
  Future<ActionResult> deleteSavedStatus(StatusMedia media) async {
    final LocalActionResult result;
    try {
      result = await _savedStatusLocalDataSource.delete(media);
    } catch (_) {
      return const ActionResult(success: false, message: 'delete_failed');
    }

    if (!result.success) {
      return const ActionResult(success: false, message: 'delete_failed');
    }
    return const ActionResult(success: true, message: 'deleted_success');
  }

  Future<void> _scanSavedFile(String path) async {
    try {
      await _mediaScannerService.scanFile(path);
    } catch (_) {
      return;
    }
  }
}
