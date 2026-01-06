import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/calendar/presentation/cubit/calendar_cubit.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/projects/presentation/cubit/projects_cubit.dart';
import '../../features/tasks/presentation/cubit/task_cubit.dart';
import '../navigation/presentation/cubit/navigation_cubit.dart';
import 'dependency_injection.dart';


List<SingleChildWidget> cubits = [...independentServices];

List<SingleChildWidget> independentServices = [
  BlocProvider<AuthCubit>(
    create: (_) => DependencyInjection.getAuthCubit(),
  ),
  BlocProvider<HomeCubit>(
    create: (_) => DependencyInjection.getHomeCubit(),
  ),
  BlocProvider<CalendarCubit>(
    create: (_) => DependencyInjection.getCalendarCubit(),
  ),
  BlocProvider<TaskCubit>(
    create: (_) => DependencyInjection.getTaskCubit(),
  ),
  BlocProvider<ProjectsCubit>(
    create: (_) => DependencyInjection.getProjectsCubit(),
  ),
  BlocProvider<NavigationCubit>(
    create: (_) => DependencyInjection.getNavigationCubit(),
  ),
];
