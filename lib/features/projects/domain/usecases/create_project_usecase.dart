import '../../../../core/utils/result.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class CreateProjectUseCase {
  final ProjectRepository _repository;

  CreateProjectUseCase(this._repository);

  Future<Result<ProjectEntity>> call(ProjectEntity project) {
    return _repository.createProject(project);
  }
}

