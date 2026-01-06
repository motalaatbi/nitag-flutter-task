import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/helpers/status_helper.dart';
import '../../../../core/shared_widgets/base/base_widget.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../home/presentation/widgets/app_bar_custom.dart';
import '../../domain/entities/project_entity.dart';
import '../cubit/projects_cubit.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    context.read<ProjectsCubit>().searchProjects(query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarCustom(
        title: 'Projects',
      ),
      body: BaseWidget(
        initFunction: () {
          context.read<ProjectsCubit>().loadProjects();
        },
        body: Column(
          children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search project here',
                hintStyle: TextManager.withColor(
                  TextManager.bodyMedium,
                  ColorsManager.grey,
                ),
                border: const UnderlineInputBorder(
                  borderSide: BorderSide(color: ColorsManager.greyLight),
                ),
                enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: ColorsManager.greyLight),
                ),
                focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: ColorsManager.greyLight),
                ),
                suffixIcon: const Icon(
                  Icons.search,
                  color: ColorsManager.grey,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
              style: TextManager.bodyMedium,
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: BlocBuilder<ProjectsCubit, ProjectsState>(
              builder: (context, state) {
                if (state is ProjectsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is ProjectsError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Error: ${state.message}'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ProjectsCubit>().loadProjects();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (state is ProjectsLoaded) {
                  if (state.projects.isEmpty) {
                    return _buildEmptyPlaceholder();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.projects.length,
                    itemBuilder: (context, index) {
                      final project = state.projects[index];
                      return _buildProjectCard(project);
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildEmptyPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.folder_outlined,
            size: 80,
            color: ColorsManager.grey,
          ),
          const SizedBox(height: 24),
          Text(
            'No Projects Yet',
            style: TextManager.headingMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first project to get started',
            style: TextManager.withColor(
              TextManager.bodyMedium,
              ColorsManager.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(ProjectEntity project) {
    final statusColor = StatusHelper.getProjectStatusColor(project.status);
    final statusText = StatusHelper.getProjectStatusText(project.status);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.2),
          child: Icon(
            Icons.folder,
            color: statusColor,
          ),
        ),
        title: Text(project.title, style: TextManager.bodyLarge),
        subtitle: Text(
          statusText,
          style: TextManager.withColor(
            TextManager.bodySmall,
            statusColor,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: ColorsManager.grey),
        onTap: () {
          context.push(
            AppConstants.routeProjectDetails,
            extra: project,
          );
        },
      ),
    );
  }
}
