import 'package:hive/hive.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<Result<List<TaskModel>>> getTasks(DateTime date);
  Future<Result<List<TaskModel>>> getAllTasks();
  Future<Result<TaskModel>> createTask(TaskModel task);
  Future<Result<TaskModel>> updateTask(TaskModel task);
  Future<Result<List<TaskModel>>> getTasksByProjectId(String projectId);
  Future<Result<void>> deleteTasksByProjectId(String projectId);
  Future<Result<void>> deleteTask(String taskId);
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Box<TaskModel> _box;

  TaskLocalDataSourceImpl(this._box);

  @override
  Future<Result<List<TaskModel>>> getTasks(DateTime date) async {
    try {
      final allTasks = _box.values.toList();
      final filteredTasks = allTasks.where((task) {
        return task.dueDate.year == date.year &&
            task.dueDate.month == date.month &&
            task.dueDate.day == date.day;
      }).toList();
      return Success(filteredTasks);
    } catch (e) {
      return Error(CacheFailure('Failed to get tasks: $e'));
    }
  }

  @override
  Future<Result<List<TaskModel>>> getAllTasks() async {
    try {
      final allTasks = _box.values.toList();
      return Success(allTasks);
    } catch (e) {
      return Error(CacheFailure('Failed to get all tasks: $e'));
    }
  }

  @override
  Future<Result<TaskModel>> createTask(TaskModel task) async {
    try {
      await _box.put(task.modelId, task);
      return Success(task);
    } catch (e) {
      return Error(CacheFailure('Failed to create task: $e'));
    }
  }

  @override
  Future<Result<TaskModel>> updateTask(TaskModel task) async {
    try {
      await _box.put(task.modelId, task);
      return Success(task);
    } catch (e) {
      return Error(CacheFailure('Failed to update task: $e'));
    }
  }

  @override
  Future<Result<List<TaskModel>>> getTasksByProjectId(String projectId) async {
    try {
      final allTasks = _box.values.toList();
      final filteredTasks = allTasks.where((task) {
        return task.modelProjectId == projectId;
      }).toList();
      return Success(filteredTasks);
    } catch (e) {
      return Error(CacheFailure('Failed to get tasks by project: $e'));
    }
  }

  @override
  Future<Result<void>> deleteTasksByProjectId(String projectId) async {
    try {
      final allTasks = _box.values.toList();
      final tasksToDelete = allTasks.where((task) {
        return task.modelProjectId == projectId;
      }).toList();
      
      for (final task in tasksToDelete) {
        await _box.delete(task.modelId);
      }
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure('Failed to delete tasks by project: $e'));
    }
  }

  @override
  Future<Result<void>> deleteTask(String taskId) async {
    try {
      await _box.delete(taskId);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure('Failed to delete task: $e'));
    }
  }
}

