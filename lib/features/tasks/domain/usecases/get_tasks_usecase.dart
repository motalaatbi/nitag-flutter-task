import '../../../../core/utils/result.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  final TaskRepository _repository;

  GetTasksUseCase(this._repository);

  Future<Result<List<TaskEntity>>> call(DateTime date) {
    return _repository.getTasks(date);
  }
}

