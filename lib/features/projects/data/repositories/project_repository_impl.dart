import '../../../../core/utils/result.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_local_datasource.dart';
import '../models/project_model.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectLocalDataSource _dataSource;

  ProjectRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<ProjectEntity>>> getProjects() async {
    final result = await _dataSource.getProjects();
    if (result is Success<List<ProjectModel>>) {
      return Success(result.data);
    } else {
      return Error((result as Error<List<ProjectModel>>).failure);
    }
  }

  @override
  Future<Result<ProjectEntity>> createProject(ProjectEntity project) async {
    final model = ProjectModel.fromEntity(project);
    final result = await _dataSource.createProject(model);
    if (result is Success<ProjectModel>) {
      return Success(result.data);
    } else {
      return Error((result as Error<ProjectModel>).failure);
    }
  }

  @override
  Future<Result<List<ProjectEntity>>> searchProjects(String query) async {
    final result = await _dataSource.searchProjects(query);
    if (result is Success<List<ProjectModel>>) {
      return Success(result.data);
    } else {
      return Error((result as Error<List<ProjectModel>>).failure);
    }
  }

  @override
  Future<Result<ProjectEntity>> updateProject(ProjectEntity project) async {
    final model = ProjectModel.fromEntity(project);
    final result = await _dataSource.updateProject(model);
    if (result is Success<ProjectModel>) {
      return Success(result.data);
    } else {
      return Error((result as Error<ProjectModel>).failure);
    }
  }

  @override
  Future<Result<void>> deleteProject(String projectId) async {
    final result = await _dataSource.deleteProject(projectId);
    if (result is Success<void>) {
      return const Success(null);
    } else {
      return Error((result as Error<void>).failure);
    }
  }
}

