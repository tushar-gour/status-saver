import '../entities/action_result.dart';
import '../entities/status_media.dart';
import '../repositories/status_repository.dart';

class SaveStatusUseCase {
  const SaveStatusUseCase(this._repository);

  final StatusRepository _repository;

  Future<ActionResult> call(StatusMedia media) {
    return _repository.saveStatus(media);
  }
}
