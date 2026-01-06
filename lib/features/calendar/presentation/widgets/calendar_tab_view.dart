import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/helpers/status_helper.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../../../tasks/domain/entities/task_entity.dart';
import '../../../tasks/presentation/cubit/task_cubit.dart';
import '../../domain/entities/calendar_event_entity.dart';
import '../cubit/calendar_cubit.dart';
import '../cubit/calendar_date_cubit.dart';
import '../cubit/calendar_tab_cubit.dart';
import '../widgets/calendar_task_item.dart';
import '../widgets/schedule_timeline.dart';

class CalendarTabView extends StatelessWidget {
  final TabController tabController;

  const CalendarTabView({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
          controller: tabController,
          indicatorSize: TabBarIndicatorSize.label,
          onTap: (index) {
            context.read<CalendarTabCubit>().changeTab(index);
          },
          tabs: const [
            Tab(text: 'Schedule'),
            Tab(text: 'Task'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: tabController,
            children: [_buildScheduleTab(), _buildTaskTab()],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleTab() {
    return BlocBuilder<CalendarCubit, CalendarState>(
      builder: (context, calendarState) {
        return BlocBuilder<TaskCubit, TaskState>(
          builder: (context, taskState) {
            return BlocBuilder<HomeCubit, HomeState>(
              builder: (context, homeState) {
                if (calendarState is CalendarLoading || taskState is TaskLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (calendarState is CalendarError) {
                  return Center(child: Text('Error: ${calendarState.message}'));
                }

                if (taskState is TaskError) {
                  return Center(child: Text('Error: ${taskState.message}'));
                }

                final List<CalendarEventEntity> allEvents = [];

                if (calendarState is CalendarLoaded) {
                  allEvents.addAll(calendarState.events);
                }

                if (taskState is TaskLoaded && homeState is HomeLoaded) {
                  final tasksAsEvents = _convertTasksToEvents(
                    taskState.tasks,
                    homeState.projects,
                  );
                  allEvents.addAll(tasksAsEvents);
                }

                return ScheduleTimeline(events: allEvents);
              },
            );
          },
        );
      },
    );
  }

  List<CalendarEventEntity> _convertTasksToEvents(
    List<TaskEntity> tasks,
    List<ProjectEntity> projects,
  ) {
    return tasks.map((task) {
      ProjectStatus? projectStatus;
      if (task.projectId != null) {
        try {
          final project = projects.firstWhere(
            (p) => p.id == task.projectId,
          );
          projectStatus = project.status;
        } catch (e) {
          projectStatus = null;
        }
      }

      final color = projectStatus != null
          ? StatusHelper.getProjectStatusColor(projectStatus)
          : Colors.grey;

      return CalendarEventEntity(
        id: task.id,
        title: task.title,
        startTime: task.dueDate,
        endTime: task.dueDate.add(const Duration(hours: 1)),
        color: color,
      );
    }).toList();
  }

  Widget _buildTaskTab() {
    return BlocBuilder<CalendarDateCubit, CalendarDateState>(
      builder: (context, dateState) {
        return BlocBuilder<TaskCubit, TaskState>(
          builder: (context, state) {
            if (state is TaskLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TaskError) {
              return Center(child: Text('Error: ${state.message}'));
            }

            if (state is TaskLoaded) {
              if (state.tasks.isEmpty) {
                return const Center(child: Text('No tasks for this date'));
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.tasks.length,
                itemBuilder: (context, index) {
                  final task = state.tasks[index];
                  return CalendarTaskItem(
                    task: task,
                    onTap: () {
                      context.push(AppConstants.routeTaskDetails, extra: task);
                    },
                  );
                },
              );
            }

            return const Center(child: Text('No tasks'));
          },
        );
      },
    );
  }
}
