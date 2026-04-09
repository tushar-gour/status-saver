import '../entities/status_media.dart';
import '../repositories/status_repository.dart';

class GetRecentSavedUseCase {
  const GetRecentSavedUseCase(this._repository);

  final StatusRepository _repository;

  Future<List<StatusMedia>> call() {
    return _repository.getRecentSavedStatuses();
  }
}
