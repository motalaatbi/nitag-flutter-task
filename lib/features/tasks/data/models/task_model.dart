import 'package:hive/hive.dart';
import '../../domain/entities/task_entity.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends TaskEntity {
  @HiveField(0)
  final String modelId;

  @HiveField(1)
  final String modelTitle;

  @HiveField(2)
  final String modelDescription;

  @HiveField(3)
  final int modelDueDate;

  @HiveField(4)
  final String modelStatus;

  @HiveField(5)
  final String? modelProjectId;

  TaskModel({
    required this.modelId,
    required this.modelTitle,
    required this.modelDescription,
    required this.modelDueDate,
    required this.modelStatus,
    this.modelProjectId,
  }) : super(
          id: modelId,
          title: modelTitle,
          description: modelDescription,
          dueDate: DateTime.fromMillisecondsSinceEpoch(modelDueDate),
          status: _statusFromString(modelStatus),
          projectId: modelProjectId,
        );

  factory TaskModel.fromEntity(TaskEntity entity) {
    return TaskModel(
      modelId: entity.id,
      modelTitle: entity.title,
      modelDescription: entity.description,
      modelDueDate: entity.dueDate.millisecondsSinceEpoch,
      modelStatus: _statusToString(entity.status),
      modelProjectId: entity.projectId,
    );
  }

  static TaskStatus _statusFromString(String status) {
    switch (status) {
      case 'new':
        return TaskStatus.newTask;
      case 'inProgress':
        return TaskStatus.inProgress;
      case 'completed':
        return TaskStatus.completed;
      case 'cancelled':
        return TaskStatus.cancelled;
      default:
        return TaskStatus.newTask;
    }
  }

  static String _statusToString(TaskStatus status) {
    switch (status) {
      case TaskStatus.newTask:
        return 'new';
      case TaskStatus.inProgress:
        return 'inProgress';
      case TaskStatus.completed:
        return 'completed';
      case TaskStatus.cancelled:
        return 'cancelled';
    }
  }
}

