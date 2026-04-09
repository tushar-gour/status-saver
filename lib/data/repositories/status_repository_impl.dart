import '../../core/services/media_scanner_service.dart';
import '../../core/services/saf_service.dart';
import '../../core/services/share_service.dart';
import '../../core/services/whatsapp_intent_service.dart';
import '../../domain/entities/action_result.dart';
import '../../domain/entities/status_media.dart';
import '../../domain/repositories/status_repository.dart';
import '../datasources/local/status_local_data_source.dart';

class StatusRepositoryImpl implements StatusRepository {
  const StatusRepositoryImpl({
    required StatusLocalDataSource localDataSource,
    required ShareService shareService,
    required WhatsappIntentService whatsappIntentService,
    required MediaScannerService mediaScannerService,
    required SafService safService,
  }) : _localDataSource = localDataSource,
       _shareService = shareService,
       _whatsappIntentService = whatsappIntentService,
       _mediaScannerService = mediaScannerService,
       _safService = safService;

  final StatusLocalDataSource _localDataSource;
  final ShareService _shareService;
  final WhatsappIntentService _whatsappIntentService;
  final MediaScannerService _mediaScannerService;
  final SafService _safService;

  @override
  Future<List<StatusMedia>> getStatuses() async {
    final models = await _localDataSource.fetchStatuses();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<StatusMedia>> getRecentSavedStatuses() async {
    final models = await _localDataSource.fetchRecentSaved();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ActionResult> saveStatus(StatusMedia media) async {
    final LocalActionResult result = await _localDataSource.saveToSavedFolder(
      media,
    );

    if (!result.success) {
      return const ActionResult(success: false, message: 'save_failed');
    }

    if (result.path != null) {
      await _mediaScannerService.scanFile(result.path!);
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
    final LocalActionResult result = await _localDataSource
        .deleteFromSavedFolder(media);
    if (!result.success) {
      return const ActionResult(success: false, message: 'delete_failed');
    }
    return const ActionResult(success: true, message: 'deleted_success');
  }

  @override
  Future<ActionResult> pickAndSaveCustomFolder() async {
    final String? folder = await _safService.pickStatusFolder();
    if (folder == null) {
      return const ActionResult(success: false, message: 'folder_pick_failed');
    }

    await _localDataSource.saveCustomFolder(folder);
    return const ActionResult(success: true, message: 'folder_added');
  }
}
