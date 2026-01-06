import 'package:hive/hive.dart';
import '../../domain/entities/project_entity.dart';

part 'project_model.g.dart';

@HiveType(typeId: 0)
class ProjectModel extends ProjectEntity {
  @HiveField(0)
  final String modelId;

  @HiveField(1)
  final String modelTitle;

  @HiveField(2)
  final String modelStatus;

  @HiveField(3)
  final int modelCreatedAt;

  ProjectModel({
    required this.modelId,
    required this.modelTitle,
    required this.modelStatus,
    required this.modelCreatedAt,
  }) : super(
          id: modelId,
          title: modelTitle,
          status: _statusFromString(modelStatus),
          createdAt: DateTime.fromMillisecondsSinceEpoch(modelCreatedAt),
        );

  factory ProjectModel.fromEntity(ProjectEntity entity) {
    return ProjectModel(
      modelId: entity.id,
      modelTitle: entity.title,
      modelStatus: _statusToString(entity.status),
      modelCreatedAt: entity.createdAt.millisecondsSinceEpoch,
    );
  }

  static ProjectStatus _statusFromString(String status) {
    switch (status) {
      case 'inProgress':
        return ProjectStatus.inProgress;
      case 'completed':
        return ProjectStatus.completed;
      case 'cancelled':
        return ProjectStatus.cancelled;
      default:
        return ProjectStatus.inProgress;
    }
  }

  static String _statusToString(ProjectStatus status) {
    switch (status) {
      case ProjectStatus.inProgress:
        return 'inProgress';
      case ProjectStatus.completed:
        return 'completed';
      case ProjectStatus.cancelled:
        return 'cancelled';
    }
  }
}

