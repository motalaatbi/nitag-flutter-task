import '../../../../core/utils/result.dart';
import '../repositories/task_repository.dart';

class DeleteTasksByProjectUseCase {
  final TaskRepository _repository;

  DeleteTasksByProjectUseCase(this._repository);

  Future<Result<void>> call(String projectId) {
    return _repository.deleteTasksByProjectId(projectId);
  }
}

