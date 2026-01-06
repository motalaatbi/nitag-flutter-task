import '../../../../core/utils/result.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasksByProjectUseCase {
  final TaskRepository _repository;

  GetTasksByProjectUseCase(this._repository);

  Future<Result<List<TaskEntity>>> call(String projectId) {
    return _repository.getTasksByProjectId(projectId);
  }
}

