import '../entities/action_result.dart';
import '../entities/status_media.dart';

abstract interface class StatusRepository {
  Future<List<StatusMedia>> getStatuses();

  Future<List<StatusMedia>> getRecentSavedStatuses();

  Future<ActionResult> saveStatus(StatusMedia media);

  Future<ActionResult> shareStatus(StatusMedia media);

  Future<ActionResult> setAsWhatsAppStatus(StatusMedia media);

  Future<ActionResult> deleteSavedStatus(StatusMedia media);

  Future<ActionResult> pickAndSaveCustomFolder();
}
