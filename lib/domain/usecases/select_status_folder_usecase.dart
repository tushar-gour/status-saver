import '../entities/action_result.dart';
import '../repositories/status_repository.dart';

class SelectStatusFolderUseCase {
  const SelectStatusFolderUseCase(this._repository);

  final StatusRepository _repository;

  Future<ActionResult> call() {
    return _repository.pickAndSaveCustomFolder();
  }
}
