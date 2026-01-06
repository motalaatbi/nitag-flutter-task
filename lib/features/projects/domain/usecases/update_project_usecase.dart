import '../../../../core/utils/result.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class UpdateProjectUseCase {
  final ProjectRepository _repository;

  UpdateProjectUseCase(this._repository);

  Future<Result<ProjectEntity>> call(ProjectEntity project) {
    return _repository.updateProject(project);
  }
}

