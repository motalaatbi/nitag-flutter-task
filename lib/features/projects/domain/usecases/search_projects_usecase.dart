import '../../../../core/utils/result.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class SearchProjectsUseCase {
  final ProjectRepository _repository;

  SearchProjectsUseCase(this._repository);

  Future<Result<List<ProjectEntity>>> call(String query) {
    return _repository.searchProjects(query);
  }
}

