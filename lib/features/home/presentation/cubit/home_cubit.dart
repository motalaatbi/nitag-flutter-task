import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/project_helper.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../../../projects/domain/usecases/get_projects_usecase.dart';
import '../../../tasks/domain/entities/task_entity.dart';
import '../../../tasks/domain/usecases/get_all_tasks_usecase.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProjectsUseCase _getProjectsUseCase;
  final GetAllTasksUseCase _getAllTasksUseCase;

  HomeCubit({
    required GetProjectsUseCase getProjectsUseCase,
    required GetAllTasksUseCase getAllTasksUseCase,
  })  : _getProjectsUseCase = getProjectsUseCase,
        _getAllTasksUseCase = getAllTasksUseCase,
        super(HomeInitial()) {
    AppLogger.debug('HomeCubit initialized');
  }

  Future<void> loadProjects() async {
    emit(HomeLoading());
    final result = await _getProjectsUseCase();
    if (result is Success<List<ProjectEntity>>) {
      final counts = ProjectHelper.countProjectsByStatus(result.data);
      final monthlyStats = await _calculateMonthlyStats();
      emit(HomeLoaded(
        projects: result.data,
        projectCounts: counts,
        monthlyStats: monthlyStats,
      ));
    } else {
      final errorMessage = (result as Error<List<ProjectEntity>>).failure.message;
      AppLogger.error('HomeCubit: Failed to load projects - $errorMessage');
      emit(HomeError(errorMessage));
    }
  }

  Future<List<MonthlyProductivity>> _calculateMonthlyStats() async {
    final tasksResult = await _getAllTasksUseCase();
    if (tasksResult is Error<List<TaskEntity>>) {
      return [];
    }

    final allTasks = (tasksResult as Success<List<TaskEntity>>).data;
    final now = DateTime.now();
    final currentYear = now.year;

    final Map<int, MonthlyProductivity> monthlyMap = {};
    for (int month = 1; month <= 12; month++) {
      monthlyMap[month] = MonthlyProductivity(
        year: currentYear,
        month: month,
        totalTasks: 0,
        completedTasks: 0,
        percentage: 0.0,
      );
    }

    for (final task in allTasks) {
      if (task.dueDate.year == currentYear &&
          task.dueDate.month >= 1 &&
          task.dueDate.month <= 12) {
        final existing = monthlyMap[task.dueDate.month]!;
        final newTotal = existing.totalTasks + 1;
        final newCompleted =
            existing.completedTasks + (task.status == TaskStatus.completed ? 1 : 0);
        final newPercentage = newTotal > 0 ? (newCompleted / newTotal) * 100 : 0.0;

        monthlyMap[task.dueDate.month] = MonthlyProductivity(
          year: existing.year,
          month: existing.month,
          totalTasks: newTotal,
          completedTasks: newCompleted,
          percentage: newPercentage,
        );
      }
    }

    return List.generate(12, (index) => monthlyMap[index + 1]!);
  }
}

