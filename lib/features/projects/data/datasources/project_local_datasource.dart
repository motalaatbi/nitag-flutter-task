import 'package:hive/hive.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../models/project_model.dart';

abstract class ProjectLocalDataSource {
  Future<Result<List<ProjectModel>>> getProjects();
  Future<Result<ProjectModel>> createProject(ProjectModel project);
  Future<Result<List<ProjectModel>>> searchProjects(String query);
  Future<Result<ProjectModel>> updateProject(ProjectModel project);
  Future<Result<void>> deleteProject(String projectId);
}

class ProjectLocalDataSourceImpl implements ProjectLocalDataSource {
  final Box<ProjectModel> _box;

  ProjectLocalDataSourceImpl(this._box);

  @override
  Future<Result<List<ProjectModel>>> getProjects() async {
    try {
      AppLogger.debug('ProjectLocalDataSource: Fetching projects from Hive');
      final projects = _box.values.toList();
      return Success(projects);
    } catch (e, stackTrace) {
      AppLogger.error('ProjectLocalDataSource: Failed to get projects', e, stackTrace);
      return Error(CacheFailure('Failed to get projects: $e'));
    }
  }

  @override
  Future<Result<ProjectModel>> createProject(ProjectModel project) async {
    try {
      AppLogger.debug('ProjectLocalDataSource: Creating project: ${project.modelTitle}');
      await _box.put(project.modelId, project);
      return Success(project);
    } catch (e, stackTrace) {
      AppLogger.error('ProjectLocalDataSource: Failed to create project', e, stackTrace);
      return Error(CacheFailure('Failed to create project: $e'));
    }
  }

  @override
  Future<Result<List<ProjectModel>>> searchProjects(String query) async {
    try {
      AppLogger.debug('ProjectLocalDataSource: Searching projects with query: $query');
      final allProjects = _box.values.toList();
      final filteredProjects = allProjects.where((project) {
        return project.modelTitle.toLowerCase().contains(query.toLowerCase());
      }).toList();
      return Success(filteredProjects);
    } catch (e, stackTrace) {
      AppLogger.error('ProjectLocalDataSource: Failed to search projects', e, stackTrace);
      return Error(CacheFailure('Failed to search projects: $e'));
    }
  }

  @override
  Future<Result<ProjectModel>> updateProject(ProjectModel project) async {
    try {
      AppLogger.debug('ProjectLocalDataSource: Updating project: ${project.modelId}');
      await _box.put(project.modelId, project);
      return Success(project);
    } catch (e, stackTrace) {
      AppLogger.error('ProjectLocalDataSource: Failed to update project', e, stackTrace);
      return Error(CacheFailure('Failed to update project: $e'));
    }
  }

  @override
  Future<Result<void>> deleteProject(String projectId) async {
    try {
      AppLogger.debug('ProjectLocalDataSource: Deleting project: $projectId');
      await _box.delete(projectId);
      return const Success(null);
    } catch (e, stackTrace) {
      AppLogger.error('ProjectLocalDataSource: Failed to delete project', e, stackTrace);
      return Error(CacheFailure('Failed to delete project: $e'));
    }
  }
}

