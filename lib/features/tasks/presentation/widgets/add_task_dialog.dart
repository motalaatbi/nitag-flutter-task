import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_text_field.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../cubit/task_cubit.dart';

class AddTaskDialog extends StatefulWidget {
  const AddTaskDialog({super.key});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  ProjectEntity? _selectedProject;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeCubit>().loadProjects();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _selectProject(ProjectEntity project) {
    setState(() {
      _selectedProject = project;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 360)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialEntryMode: TimePickerEntryMode.inputOnly,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _createTask() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedProject == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a project')),
      );
      return;
    }

    final dueDate = DateTimeHelper.combineDateAndTime(
      _selectedDate,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    context.read<TaskCubit>().createTaskWithParams(
      _titleController.text.trim(),
      _descriptionController.text.trim(),
      dueDate,
      _selectedProject!.id,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Task',
                  style: TextManager.headingMedium,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Task Name',
                  controller: _titleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter task name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Description',
                  controller: _descriptionController,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _pickDate,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: ColorsManager.grey),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                DateTimeHelper.formatDateWithSlash(_selectedDate),
                                style: TextManager.bodyMedium,
                              ),
                              const Icon(
                                Icons.calendar_today,
                                size: 18,
                                color: ColorsManager.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: _pickTime,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: ColorsManager.grey),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedTime.format(context),
                                style: TextManager.bodyMedium,
                              ),
                              const Icon(
                                Icons.access_time,
                                size: 18,
                                color: ColorsManager.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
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
                const SizedBox(height: 24),
                CustomButton(
                  text: 'Add Task',
                  onPressed: _createTask,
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


