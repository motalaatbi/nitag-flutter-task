import 'package:flutter/material.dart';
import '../../../features/projects/domain/entities/project_entity.dart';
import '../../../features/tasks/domain/entities/task_entity.dart';
import '../theme/colors_manager.dart';

class StatusHelper {
  static String getTaskStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.newTask:
        return 'New';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completed:
        return 'Completed';
      case TaskStatus.cancelled:
        return 'Cancelled';
    }
  }

  static Color getTaskStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.newTask:
        return ColorsManager.blue;
      case TaskStatus.inProgress:
        return ColorsManager.blue;
      case TaskStatus.completed:
        return ColorsManager.green;
      case TaskStatus.cancelled:
        return ColorsManager.red;
    }
  }

  static String getProjectStatusText(ProjectStatus status) {
    switch (status) {
      case ProjectStatus.inProgress:
        return 'In Progress';
      case ProjectStatus.completed:
        return 'Completed';
      case ProjectStatus.cancelled:
        return 'Cancelled';
    }
  }

  static Color getProjectStatusColor(ProjectStatus status) {
    switch (status) {
      case ProjectStatus.inProgress:
        return ColorsManager.blue;
      case ProjectStatus.completed:
        return ColorsManager.green;
      case ProjectStatus.cancelled:
        return ColorsManager.red;
    }
  }
}

