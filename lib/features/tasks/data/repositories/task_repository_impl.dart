import '../../../../core/utils/result.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource _localDataSource;

  TaskRepositoryImpl(this._localDataSource);

  @override
  Future<Result<List<TaskEntity>>> getTasks(DateTime date) async {
    final result = await _localDataSource.getTasks(date);
    if (result is Success<List<TaskModel>>) {
      return Success(result.data.map((e) => e as TaskEntity).toList());
    } else {
      return Error((result as Error<List<TaskModel>>).failure);
    }
  }

  @override
  Future<Result<List<TaskEntity>>> getAllTasks() async {
    final result = await _localDataSource.getAllTasks();
    if (result is Success<List<TaskModel>>) {
      return Success(result.data.map((e) => e as TaskEntity).toList());
    } else {
      return Error((result as Error<List<TaskModel>>).failure);
    }
  }

  @override
  Future<Result<TaskEntity>> createTask(TaskEntity task) async {
    final model = TaskModel.fromEntity(task);
    final result = await _localDataSource.createTask(model);
    if (result is Success<TaskModel>) {
      return Success(result.data as TaskEntity);
    } else {
      return Error((result as Error<TaskModel>).failure);
    }
  }

  @override
  Future<Result<TaskEntity>> updateTask(TaskEntity task) async {
    final model = TaskModel.fromEntity(task);
    final result = await _localDataSource.updateTask(model);
    if (result is Success<TaskModel>) {
      return Success(result.data as TaskEntity);
    } else {
      return Error((result as Error<TaskModel>).failure);
    }
  }

  @override
  Future<Result<List<TaskEntity>>> getTasksByProjectId(String projectId) async {
    final result = await _localDataSource.getTasksByProjectId(projectId);
    if (result is Success<List<TaskModel>>) {
      return Success(result.data.map((e) => e as TaskEntity).toList());
    } else {
      return Error((result as Error<List<TaskModel>>).failure);
    }
  }

  @override
  Future<Result<void>> deleteTasksByProjectId(String projectId) async {
    final result = await _localDataSource.deleteTasksByProjectId(projectId);
    if (result is Success<void>) {
      return const Success(null);
    } else {
      return Error((result as Error<void>).failure);
    }
  }

  @override
  Future<Result<void>> deleteTask(String taskId) async {
    final result = await _localDataSource.deleteTask(taskId);
    if (result is Success<void>) {
      return const Success(null);
    } else {
      return Error((result as Error<void>).failure);
    }
  }
}

