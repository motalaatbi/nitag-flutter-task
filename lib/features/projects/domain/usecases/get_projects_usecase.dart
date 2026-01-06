import '../../../../core/utils/result.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class GetProjectsUseCase {
  final ProjectRepository _repository;

  GetProjectsUseCase(this._repository);

  Future<Result<List<ProjectEntity>>> call() {
    return _repository.getProjects();
  }
}

