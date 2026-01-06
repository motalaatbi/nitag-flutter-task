import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/delete_tasks_by_project_usecase.dart';
import '../../domain/usecases/get_all_tasks_usecase.dart';
import '../../domain/usecases/get_tasks_by_project_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final GetTasksUseCase _getTasksUseCase;
  final GetAllTasksUseCase _getAllTasksUseCase;
  final CreateTaskUseCase _createTaskUseCase;
  final UpdateTaskUseCase _updateTaskUseCase;
  final GetTasksByProjectUseCase _getTasksByProjectUseCase;
  final DeleteTasksByProjectUseCase _deleteTasksByProjectUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;

  TaskCubit({
    required GetTasksUseCase getTasksUseCase,
    required GetAllTasksUseCase getAllTasksUseCase,
    required CreateTaskUseCase createTaskUseCase,
    required UpdateTaskUseCase updateTaskUseCase,
    required GetTasksByProjectUseCase getTasksByProjectUseCase,
    required DeleteTasksByProjectUseCase deleteTasksByProjectUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
  }) : _getTasksUseCase = getTasksUseCase,
       _getAllTasksUseCase = getAllTasksUseCase,
       _createTaskUseCase = createTaskUseCase,
       _updateTaskUseCase = updateTaskUseCase,
       _getTasksByProjectUseCase = getTasksByProjectUseCase,
       _deleteTasksByProjectUseCase = deleteTasksByProjectUseCase,
       _deleteTaskUseCase = deleteTaskUseCase,
       super(TaskInitial()) {
    AppLogger.debug('TaskCubit initialized');
  }

  Future<void> loadTasks(DateTime date) async {
    emit(TaskLoading());
    final result = await _getTasksUseCase(date);
    if (result is Success<List<TaskEntity>>) {
      emit(TaskLoaded(result.data));
    } else {
      final errorMessage = (result as Error<List<TaskEntity>>).failure.message;
      AppLogger.error('TaskCubit: Failed to load tasks - $errorMessage');
      emit(TaskError(errorMessage));
    }
  }

  Future<void> createTask(TaskEntity task) async {
    final result = await _createTaskUseCase(task);
    if (result is Success<TaskEntity>) {
      await loadTasks(task.dueDate);
    } else {
      final errorMessage = (result as Error<TaskEntity>).failure.message;
      AppLogger.error('TaskCubit: Failed to create task - $errorMessage');
      emit(TaskError(errorMessage));
    }
  }

  Future<void> createTaskWithParams(
    String title,
    String description,
    DateTime dueDate,
    String projectId,
  ) async {
    final task = TaskEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      dueDate: dueDate,
      status: TaskStatus.newTask,
      projectId: projectId,
    );
    await createTask(task);
  }

  Future<void> updateTask(TaskEntity task) async {
    final result = await _updateTaskUseCase(task);
    if (result is Success<TaskEntity>) {
      await loadTasks(task.dueDate);
    } else {
      final errorMessage = (result as Error<TaskEntity>).failure.message;
      AppLogger.error('TaskCubit: Failed to update task - $errorMessage');
      emit(TaskError(errorMessage));
    }
  }

  Future<void> loadAllTasks() async {
    emit(TaskLoading());
    final result = await _getAllTasksUseCase();
    if (result is Success<List<TaskEntity>>) {
      emit(TaskLoaded(result.data));
    } else {
      final errorMessage = (result as Error<List<TaskEntity>>).failure.message;
      AppLogger.error('TaskCubit: Failed to load all tasks - $errorMessage');
      emit(TaskError(errorMessage));
    }
  }

  Future<void> loadTasksByProject(String projectId) async {
    emit(TaskLoading());
    final result = await _getTasksByProjectUseCase(projectId);
    if (result is Success<List<TaskEntity>>) {
      emit(TaskLoaded(result.data));
    } else {
      final errorMessage = (result as Error<List<TaskEntity>>).failure.message;
      AppLogger.error(
        'TaskCubit: Failed to load tasks by project - $errorMessage',
      );
      emit(TaskError(errorMessage));
    }
  }

  Future<void> deleteTasksByProject(String projectId) async {
    final result = await _deleteTasksByProjectUseCase(projectId);
    if (result is Error<void>) {
      final errorMessage = result.failure.message;
      AppLogger.error(
        'TaskCubit: Failed to delete tasks by project - $errorMessage',
      );
      emit(TaskError(errorMessage));
    }
  }

  Future<void> deleteTask(String taskId, DateTime dueDate) async {
    final result = await _deleteTaskUseCase(taskId);
    if (result is Success<void>) {
      await loadTasks(dueDate);
    } else {
      final errorMessage = (result as Error<void>).failure.message;
      AppLogger.error('TaskCubit: Failed to delete task - $errorMessage');
      emit(TaskError(errorMessage));
    }
  }
}
