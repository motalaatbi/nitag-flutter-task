part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<ProjectEntity> projects;
  final Map<ProjectStatus, int> projectCounts;
  final List<MonthlyProductivity> monthlyStats;

  const HomeLoaded({
    required this.projects,
    required this.projectCounts,
    required this.monthlyStats,
  });

  @override
  List<Object> get props => [projects, projectCounts, monthlyStats];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}

class MonthlyProductivity extends Equatable {
  final int year;
  final int month;
  final int totalTasks;
  final int completedTasks;
  final double percentage;

  const MonthlyProductivity({
    required this.year,
    required this.month,
    required this.totalTasks,
    required this.completedTasks,
    required this.percentage,
  });

  @override
  List<Object> get props => [year, month, totalTasks, completedTasks, percentage];
}

