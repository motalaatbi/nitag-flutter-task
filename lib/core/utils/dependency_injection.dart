import '../../core/managers/hive_manager.dart';
import '../../core/managers/shared_preferences_manager.dart';
import '../../core/navigation/presentation/cubit/navigation_cubit.dart';
import '../../core/services/auth_service.dart';
import '../../core/utils/logger.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/calendar/data/datasources/calendar_local_datasource.dart';
import '../../features/calendar/data/repositories/calendar_repository_impl.dart';
import '../../features/calendar/domain/usecases/create_event_usecase.dart';
import '../../features/calendar/domain/usecases/get_events_usecase.dart';
import '../../features/calendar/presentation/cubit/calendar_cubit.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/projects/data/datasources/project_local_datasource.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/domain/usecases/create_project_usecase.dart';
import '../../features/projects/domain/usecases/delete_project_usecase.dart';
import '../../features/projects/domain/usecases/get_projects_usecase.dart';
import '../../features/projects/domain/usecases/search_projects_usecase.dart';
import '../../features/projects/domain/usecases/update_project_usecase.dart';
import '../../features/projects/presentation/cubit/projects_cubit.dart';
import '../../features/tasks/data/datasources/task_local_datasource.dart';
import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/usecases/create_task_usecase.dart';
import '../../features/tasks/domain/usecases/delete_task_usecase.dart';
import '../../features/tasks/domain/usecases/delete_tasks_by_project_usecase.dart';
import '../../features/tasks/domain/usecases/get_all_tasks_usecase.dart';
import '../../features/tasks/domain/usecases/get_tasks_by_project_usecase.dart';
import '../../features/tasks/domain/usecases/get_tasks_usecase.dart';
import '../../features/tasks/domain/usecases/update_task_usecase.dart';
import '../../features/tasks/presentation/cubit/task_cubit.dart';

class DependencyInjection {
  static Future<void> init() async {
    try {
      await HiveManager.init();
      await SharedPreferencesManager.init();
    } catch (e, stackTrace) {
      AppLogger.fatal('Failed to initialize Dependency Injection', e, stackTrace);
      rethrow;
    }
  }

  static AuthCubit getAuthCubit() {
    final authService = AuthService();
    final dataSource = AuthRemoteDataSourceImpl(authService);
    final repository = AuthRepositoryImpl(dataSource);

    return AuthCubit(
      loginUseCase: LoginUseCase(repository),
      registerUseCase: RegisterUseCase(repository),
      logoutUseCase: LogoutUseCase(repository),
    );
  }

  static HomeCubit getHomeCubit() {
    final projectDataSource = ProjectLocalDataSourceImpl(HiveManager.projectBox);
    final projectRepository = ProjectRepositoryImpl(projectDataSource);
    final taskDataSource = TaskLocalDataSourceImpl(HiveManager.taskBox);
    final taskRepository = TaskRepositoryImpl(taskDataSource);
    return HomeCubit(
      getProjectsUseCase: GetProjectsUseCase(projectRepository),
      getAllTasksUseCase: GetAllTasksUseCase(taskRepository),
    );
  }

  static CalendarCubit getCalendarCubit() {
    final dataSource = CalendarLocalDataSourceImpl(HiveManager.calendarBox);
    final repository = CalendarRepositoryImpl(dataSource);

    return CalendarCubit(
      getEventsUseCase: GetEventsUseCase(repository),
      createEventUseCase: CreateEventUseCase(repository),
    );
  }

  static TaskCubit getTaskCubit() {
    final dataSource = TaskLocalDataSourceImpl(HiveManager.taskBox);
    final repository = TaskRepositoryImpl(dataSource);

    return TaskCubit(
      getTasksUseCase: GetTasksUseCase(repository),
      getAllTasksUseCase: GetAllTasksUseCase(repository),
      createTaskUseCase: CreateTaskUseCase(repository),
      updateTaskUseCase: UpdateTaskUseCase(repository),
      getTasksByProjectUseCase: GetTasksByProjectUseCase(repository),
      deleteTasksByProjectUseCase: DeleteTasksByProjectUseCase(repository),
      deleteTaskUseCase: DeleteTaskUseCase(repository),
    );
  }

  static ProjectsCubit getProjectsCubit() {
    final dataSource = ProjectLocalDataSourceImpl(HiveManager.projectBox);
    final repository = ProjectRepositoryImpl(dataSource);

    return ProjectsCubit(
      getProjectsUseCase: GetProjectsUseCase(repository),
      createProjectUseCase: CreateProjectUseCase(repository),
      searchProjectsUseCase: SearchProjectsUseCase(repository),
      updateProjectUseCase: UpdateProjectUseCase(repository),
      deleteProjectUseCase: DeleteProjectUseCase(repository),
    );
  }

  static NavigationCubit getNavigationCubit() {
    return NavigationCubit();
  }
}
