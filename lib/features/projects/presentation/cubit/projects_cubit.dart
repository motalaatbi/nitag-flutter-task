import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/logger.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';
import '../../domain/usecases/get_projects_usecase.dart';
import '../../domain/usecases/search_projects_usecase.dart';
import '../../domain/usecases/update_project_usecase.dart';

part 'projects_state.dart';

class ProjectsCubit extends Cubit<ProjectsState> {
  final GetProjectsUseCase _getProjectsUseCase;
  final CreateProjectUseCase _createProjectUseCase;
  final SearchProjectsUseCase _searchProjectsUseCase;
  final UpdateProjectUseCase _updateProjectUseCase;
  final DeleteProjectUseCase _deleteProjectUseCase;

  ProjectsCubit({
    required GetProjectsUseCase getProjectsUseCase,
    required CreateProjectUseCase createProjectUseCase,
    required SearchProjectsUseCase searchProjectsUseCase,
    required UpdateProjectUseCase updateProjectUseCase,
    required DeleteProjectUseCase deleteProjectUseCase,
  })  : _getProjectsUseCase = getProjectsUseCase,
        _createProjectUseCase = createProjectUseCase,
        _searchProjectsUseCase = searchProjectsUseCase,
        _updateProjectUseCase = updateProjectUseCase,
        _deleteProjectUseCase = deleteProjectUseCase,
        super(ProjectsInitial()) {
    AppLogger.debug('ProjectsCubit initialized');
  }

  Future<void> loadProjects() async {
    emit(ProjectsLoading());
    final result = await _getProjectsUseCase();
    if (result is Success<List<ProjectEntity>>) {
      emit(ProjectsLoaded(result.data));
    } else {
      final errorMessage = (result as Error<List<ProjectEntity>>).failure.message;
      AppLogger.error('ProjectsCubit: Failed to load projects - $errorMessage');
      emit(ProjectsError(errorMessage));
    }
  }

  Future<void> createProject(ProjectEntity project) async {
    final result = await _createProjectUseCase(project);
    if (result is Success<ProjectEntity>) {
      await loadProjects();
    } else {
      final errorMessage = (result as Error<ProjectEntity>).failure.message;
      AppLogger.error('ProjectsCubit: Failed to create project - $errorMessage');
      emit(ProjectsError(errorMessage));
    }
  }

  Future<void> searchProjects(String query) async {
    if (query.isEmpty) {
      await loadProjects();
      return;
    }

    emit(ProjectsLoading());
    final result = await _searchProjectsUseCase(query);
    if (result is Success<List<ProjectEntity>>) {
      emit(ProjectsLoaded(result.data));
    } else {
      final errorMessage = (result as Error<List<ProjectEntity>>).failure.message;
      AppLogger.error('ProjectsCubit: Failed to search projects - $errorMessage');
      emit(ProjectsError(errorMessage));
    }
  }

  Future<void> updateProject(ProjectEntity project) async {
    final result = await _updateProjectUseCase(project);
    if (result is Success<ProjectEntity>) {
      await loadProjects();
    } else {
      final errorMessage = (result as Error<ProjectEntity>).failure.message;
      AppLogger.error('ProjectsCubit: Failed to update project - $errorMessage');
      emit(ProjectsError(errorMessage));
    }
  }

  Future<void> updateProjectWithParams(
    String projectId,
    String title,
    ProjectStatus status,
  ) async {
    final currentState = state;
    if (currentState is ProjectsLoaded) {
      final project = currentState.projects.firstWhere(
        (p) => p.id == projectId,
        orElse: () => throw Exception('Project not found'),
      );
      final updatedProject = ProjectEntity(
        id: project.id,
        title: title,
        status: status,
        createdAt: project.createdAt,
      );
      await updateProject(updatedProject);
    }
  }

  Future<void> deleteProject(String projectId) async {
    final result = await _deleteProjectUseCase(projectId);
    if (result is Success<void>) {
      await loadProjects();
    } else {
      final errorMessage = (result as Error<void>).failure.message;
      AppLogger.error('ProjectsCubit: Failed to delete project - $errorMessage');
      emit(ProjectsError(errorMessage));
    }
  }
}

