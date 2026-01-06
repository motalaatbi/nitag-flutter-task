import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/helpers/status_helper.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_text_field.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../../../tasks/domain/entities/task_entity.dart';
import '../../../tasks/presentation/cubit/task_cubit.dart';
import '../../domain/entities/calendar_event_entity.dart';
import '../cubit/calendar_cubit.dart';
import '../cubit/calendar_date_cubit.dart';

class AddEventDialog extends StatefulWidget {
  final DateTime selectedDate;

  const AddEventDialog({super.key, required this.selectedDate});

  @override
  State<AddEventDialog> createState() => _AddEventDialogState();
}

class _AddEventDialogState extends State<AddEventDialog> {
  final _formKey = GlobalKey<FormState>();
  final _taskNameController = TextEditingController();
  DateTime? _selectedDateTime;
  ProjectEntity? _selectedProject;
  TimeOfDay? _selectedTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeCubit>().loadProjects();
    });
  }

  @override
  void dispose() {
    _taskNameController.dispose();
    super.dispose();
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        setState(() {
          _selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
          _selectedTime = time;
        });
      }
    }
  }

  void _selectProject(ProjectEntity project) {
    setState(() {
      _selectedProject = project;
    });
  }


  void _handleSubmit() async {
    if (_formKey.currentState!.validate() &&
        _selectedDateTime != null &&
        _selectedProject != null) {
      final taskId = DateTime.now().millisecondsSinceEpoch.toString();
      
      final event = CalendarEventEntity(
        id: taskId,
        title: _taskNameController.text.trim(),
        startTime: _selectedDateTime!,
        endTime: _selectedDateTime!.add(const Duration(hours: 1)),
        color: StatusHelper.getProjectStatusColor(_selectedProject!.status),
      );

      final task = TaskEntity(
        id: taskId,
        title: _taskNameController.text.trim(),
        description: '',
        dueDate: _selectedDateTime!,
        status: TaskStatus.newTask,
        projectId: _selectedProject!.id,
      );

      final selectedDate = context.read<CalendarDateCubit>().state.selectedDate;
      
      final currentViewDate = DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      );

      await context.read<CalendarCubit>().createEvent(event);
      await context.read<TaskCubit>().createTask(task);
      
      await context.read<CalendarCubit>().loadEvents(currentViewDate);
      await context.read<TaskCubit>().loadTasks(currentViewDate);
      
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Add Task', style: TextManager.headingSmall),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  label: 'Task Name',
                  hint: 'Enter task name',
                  controller: _taskNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter task name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: _selectDateTime,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorsManager.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date & Time',
                              style: TextManager.labelMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _selectedDateTime != null
                                  ? '${DateTimeHelper.formatDateShort(_selectedDateTime!)} ${_selectedTime!.format(context)}'
                                  : 'Select date and time',
                              style: TextManager.bodyMedium,
                            ),
                          ],
                        ),
                        const Icon(Icons.calendar_today),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Project', style: TextManager.labelMedium),
                const SizedBox(height: 8),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoading) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }

                    if (state is HomeLoaded) {
                      if (state.projects.isEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: ColorsManager.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'No projects available. Create a project first.',
                            style: TextManager.withColor(
                              TextManager.bodySmall,
                              ColorsManager.grey,
                            ),
                          ),
                        );
                      }

                      return Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorsManager.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<ProjectEntity>(
                            isExpanded: true,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            hint: const Text('Select project'),
                            value: _selectedProject,
                            items: state.projects.map((project) {
                              return DropdownMenuItem<ProjectEntity>(
                                value: project,
                                child: Text(project.title),
                              );
                            }).toList(),
                            onChanged: (project) {
                              if (project != null) {
                                _selectProject(project);
                              }
                            },
                          ),
                        ),
                      );
                    }

                    return const SizedBox();
                  },
                ),
                const SizedBox(height: 32),
                CustomButton(
                  text: 'Add Task',
                  onPressed: _handleSubmit,
                  backgroundColor: ColorsManager.blue900,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
