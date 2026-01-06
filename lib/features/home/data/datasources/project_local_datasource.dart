import 'package:hive/hive.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../models/project_model.dart';

abstract class ProjectLocalDataSource {
  Future<Result<List<ProjectModel>>> getProjects();
  Future<Result<ProjectModel>> createProject(ProjectModel project);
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
}

