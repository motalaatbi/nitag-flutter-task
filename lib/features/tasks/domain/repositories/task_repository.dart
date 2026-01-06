import '../../../../core/utils/result.dart';
import '../entities/task_entity.dart';

abstract class TaskRepository {
  Future<Result<List<TaskEntity>>> getTasks(DateTime date);
  Future<Result<List<TaskEntity>>> getAllTasks();
  Future<Result<TaskEntity>> createTask(TaskEntity task);
  Future<Result<TaskEntity>> updateTask(TaskEntity task);
  Future<Result<List<TaskEntity>>> getTasksByProjectId(String projectId);
  Future<Result<void>> deleteTasksByProjectId(String projectId);
  Future<Result<void>> deleteTask(String taskId);
}

