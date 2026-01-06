import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/navigation/presentation/screens/main_navigation_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/projects/domain/entities/project_entity.dart';
import '../../features/projects/presentation/screens/project_details_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/tasks/domain/entities/task_entity.dart';
import '../../features/tasks/presentation/screens/task_details_screen.dart';

class AppRouter {
  static GoRouter get router => _router;

  static final _router = GoRouter(
    initialLocation: AppConstants.routeSplash,
    routes: [
      GoRoute(
        path: AppConstants.routeSplash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppConstants.routeLogin,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppConstants.routeRegister,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppConstants.routeHome,
        builder: (context, state) => const MainNavigationScreen(),
      ),
      GoRoute(
        path: AppConstants.routeTaskDetails,
        builder: (context, state) {
          final task = state.extra as TaskEntity;
          return TaskDetailsScreen(task: task);
        },
      ),
      GoRoute(
        path: AppConstants.routeProjectDetails,
        builder: (context, state) {
          final project = state.extra as ProjectEntity;
          return ProjectDetailsScreen(project: project);
        },
      ),
    ],
  );
}

