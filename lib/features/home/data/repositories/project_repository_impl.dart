import '../../../../core/utils/result.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_local_datasource.dart';
import '../models/project_model.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectLocalDataSource _localDataSource;

  ProjectRepositoryImpl(this._localDataSource);

  @override
  Future<Result<List<ProjectEntity>>> getProjects() async {
    final result = await _localDataSource.getProjects();
    if (result is Success<List<ProjectModel>>) {
      return Success(result.data.map((e) => e as ProjectEntity).toList());
    } else {
      return Error((result as Error<List<ProjectModel>>).failure);
    }
  }

  @override
  Future<Result<ProjectEntity>> createProject(ProjectEntity project) async {
    final model = ProjectModel.fromEntity(project);
    final result = await _localDataSource.createProject(model);
    if (result is Success<ProjectModel>) {
      return Success(result.data as ProjectEntity);
    } else {
      return Error((result as Error<ProjectModel>).failure);
    }
  }
}
