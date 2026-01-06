import '../../../../core/utils/result.dart';
import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository _repository;

  DeleteTaskUseCase(this._repository);

  Future<Result<void>> call(String taskId) {
    return _repository.deleteTask(taskId);
  }
}

