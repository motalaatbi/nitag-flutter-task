import '../../../features/projects/domain/entities/project_entity.dart';

class ProjectHelper {
  static Map<ProjectStatus, int> countProjectsByStatus(
    List<ProjectEntity> projects,
  ) {
    return {
      ProjectStatus.inProgress:
          projects.where((p) => p.status == ProjectStatus.inProgress).length,
      ProjectStatus.completed:
          projects.where((p) => p.status == ProjectStatus.completed).length,
      ProjectStatus.cancelled:
          projects.where((p) => p.status == ProjectStatus.cancelled).length,
    };
  }
}

