import '../entities/action_result.dart';
import '../entities/status_media.dart';
import '../repositories/status_repository.dart';

class ShareStatusUseCase {
  const ShareStatusUseCase(this._repository);

  final StatusRepository _repository;

  Future<ActionResult> call(StatusMedia media) {
    return _repository.shareStatus(media);
  }
}
