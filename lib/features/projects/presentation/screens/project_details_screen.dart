import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/helpers/status_helper.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_text_field.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../tasks/domain/entities/task_entity.dart';
import '../../../tasks/presentation/cubit/task_cubit.dart';
import '../../domain/entities/project_entity.dart';
import '../cubit/projects_cubit.dart';

class ProjectDetailsScreen extends StatefulWidget {
  final ProjectEntity project;

  const ProjectDetailsScreen({super.key, required this.project});

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  late TextEditingController _nameController;
  late ProjectStatus _selectedStatus;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.project.title);
    _selectedStatus = widget.project.status;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskCubit>().loadTasksByProject(widget.project.id);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
      if (!_isEditing) {
        _nameController.text = widget.project.title;
        _selectedStatus = widget.project.status;
      }
    });
  }

  void _saveChanges() {
    context.read<ProjectsCubit>().updateProjectWithParams(
      widget.project.id,
      _nameController.text.trim(),
      _selectedStatus,
    );
    setState(() {
      _isEditing = false;
    });
  }

  void _deleteProject() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Project'),
        content: const Text(
          'Are you sure you want to delete this project? All tasks in this project will also be deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<TaskCubit>().deleteTasksByProject(widget.project.id);
              await context.read<ProjectsCubit>().deleteProject(widget.project.id);
              if (context.mounted) {
                context.pop();
              }
            },
            child: const Text('Delete', style: TextStyle(color: ColorsManager.red)),
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Details'),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _saveChanges,
            )
          else
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _toggleEdit,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Project Name Section
            Text('Project Name', style: TextManager.labelMedium),
            const SizedBox(height: 8),
            if (_isEditing)
              CustomTextField(
                label: 'Project Name',
                controller: _nameController,
                hint: 'Enter project name',
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ColorsManager.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: ColorsManager.greyLight),
                ),
                child: Text(
                  widget.project.title,
                  style: TextManager.bodyLarge,
                ),
              ),
            const SizedBox(height: 24),
            // Project Status Section
            Text('Status', style: TextManager.labelMedium),
            const SizedBox(height: 8),
            if (_isEditing)
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: ColorsManager.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<ProjectStatus>(
                    isExpanded: true,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    value: _selectedStatus,
                    items: ProjectStatus.values.map((status) {
                      return DropdownMenuItem<ProjectStatus>(
                        value: status,
                        child: Text(StatusHelper.getProjectStatusText(status)),
                      );
                    }).toList(),
                    onChanged: (status) {
                      if (status != null) {
                        setState(() {
                          _selectedStatus = status;
                        });
                      }
                    },
                  ),
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: StatusHelper.getProjectStatusColor(widget.project.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: StatusHelper.getProjectStatusColor(widget.project.status),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: StatusHelper.getProjectStatusColor(widget.project.status),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      StatusHelper.getProjectStatusText(widget.project.status),
                      style: TextManager.bodyMedium.copyWith(
                        color: StatusHelper.getProjectStatusColor(widget.project.status),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 32),
            // Tasks Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Tasks', style: TextManager.headingSmall),
                BlocBuilder<TaskCubit, TaskState>(
                  builder: (context, state) {
                    if (state is TaskLoaded) {
                      return Text(
                        '${state.tasks.length} tasks',
                        style: TextManager.bodySmall.copyWith(
                          color: ColorsManager.grey,
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            BlocBuilder<TaskCubit, TaskState>(
              builder: (context, state) {
                if (state is TaskLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is TaskError) {
                  return Center(
                    child: Text('Error: ${state.message}'),
                  );
                }

                if (state is TaskLoaded) {
                  if (state.tasks.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.task_outlined,
                              size: 64,
                              color: ColorsManager.grey,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No tasks in this project',
                              style: TextManager.bodyMedium.copyWith(
                                color: ColorsManager.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.tasks.length,
                    itemBuilder: (context, index) {
                      final task = state.tasks[index];
                      return _buildTaskCard(task);
                    },
                  );
                }

                return const SizedBox();
              },
            ),
            const SizedBox(height: 32),
            // Delete Button
            CustomButton(
              text: 'Delete Project',
              onPressed: _deleteProject,
              backgroundColor: ColorsManager.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(TaskEntity task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(task.title, style: TextManager.bodyLarge),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                task.description,
                style: TextManager.bodySmall.copyWith(
                  color: ColorsManager.grey,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 4),
            Text(
              'Due: ${DateTimeHelper.formatDateShort(task.dueDate)}',
              style: TextManager.bodySmall.copyWith(
                color: ColorsManager.grey,
              ),
            ),
          ],
        ),
        trailing: _getStatusChip(task.status),
        onTap: () {
          context.push(
            AppConstants.routeTaskDetails,
            extra: task,
          );
        },
      ),
    );
  }

  Widget _getStatusChip(TaskStatus status) {
    final color = StatusHelper.getTaskStatusColor(status);
    final text = StatusHelper.getTaskStatusText(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextManager.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

