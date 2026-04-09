import '../entities/status_media.dart';
import '../repositories/status_repository.dart';

class GetStatusesUseCase {
  const GetStatusesUseCase(this._repository);

  final StatusRepository _repository;

  Future<List<StatusMedia>> call() {
    return _repository.getStatuses();
  }
}
