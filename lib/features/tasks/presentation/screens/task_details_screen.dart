import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/status_helper.dart';
import '../../../../core/shared_widgets/base/base_widget.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/shared_widgets/custom_text_field.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../home/presentation/widgets/app_bar_custom.dart';
import '../../domain/entities/task_entity.dart';
import '../cubit/task_cubit.dart';

class TaskDetailsScreen extends StatefulWidget {
  final TaskEntity task;

  const TaskDetailsScreen({super.key, required this.task});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late TaskStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.task.title);
    _descriptionController = TextEditingController(text: widget.task.description);
    _selectedStatus = widget.task.status;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _updateTask() {
    final updatedTask = TaskEntity(
      id: widget.task.id,
      title: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      dueDate: widget.task.dueDate,
      status: _selectedStatus,
      projectId: widget.task.projectId,
    );

    context.read<TaskCubit>().updateTask(updatedTask);
    Navigator.of(context).pop();
  }

  void _deleteTask() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Task'),
        content: const Text(
          'Are you sure you want to delete this task? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await context.read<TaskCubit>().deleteTask(
                    widget.task.id,
                    widget.task.dueDate,
                  );
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: ColorsManager.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      appBar: const AppBarCustom(title: 'Task Details'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Task Name',
              hint: 'Enter task name',
              controller: _nameController,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Task Description',
                hintText: 'Enter task description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 20),
            Text('Task Status', style: TextManager.labelMedium),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: ColorsManager.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<TaskStatus>(
                  isExpanded: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  value: _selectedStatus,
                  items: TaskStatus.values.map((status) {
                    return DropdownMenuItem<TaskStatus>(
                      value: status,
                      child: Text(StatusHelper.getTaskStatusText(status)),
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
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: 'Update Task',
              onPressed: _updateTask,
              backgroundColor: ColorsManager.blue900,
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: 'Delete Task',
              onPressed: _deleteTask,
              backgroundColor: ColorsManager.red,
            ),
          ],
        ),
      ),
    );
  }
}

