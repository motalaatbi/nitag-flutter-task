import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nitag_flutter_task/core/theme/colors_manager.dart';

import '../../../../features/calendar/presentation/screens/calendar_screen.dart';
import '../../../../features/home/presentation/screens/home_screen.dart';
import '../../../../features/profile/presentation/screens/profile_screen.dart';
import '../../../../features/projects/presentation/screens/projects_screen.dart';
import '../../../../features/projects/presentation/widgets/add_project_dialog.dart';
import '../../../../features/tasks/presentation/widgets/add_task_dialog.dart';
import '../../../shared_widgets/base/base_widget.dart';
import '../../../theme/assets.gen.dart';
import '../cubit/navigation_cubit.dart';
import '../widgets/bottom_navigation.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final currentIndex = state is NavigationChanged ? state.index : 0;

        return BaseWidget(
          body: _getBody(currentIndex),
          floatingActionButton: GestureDetector(
            onTap: () => _showAddOptions(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: ColorsManager.black,
              ),
              child: Assets.icons.plus.svg(),
            ),
          ),
          bottomWidget: BottomNavigation(
            currentIndex: currentIndex,
            onTap: (index) {
              context.read<NavigationCubit>().changeIndex(index);
            },
          ),
        );
      },
    );
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (bottomSheetContext) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Create',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.folder, color: ColorsManager.blue),
                title: const Text('Add Project'),
                onTap: () {
                  Navigator.of(bottomSheetContext).pop();
                  showDialog(
                    context: context,
                    builder: (dialogContext) => const AddProjectDialog(),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.check_circle, color: ColorsManager.green),
                title: const Text('Add Task'),
                onTap: () {
                  Navigator.of(bottomSheetContext).pop();
                  showDialog(
                    context: context,
                    builder: (dialogContext) => const AddTaskDialog(),
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _getBody(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const ProjectsScreen();
      case 2:
        return const Center(child: Text('Add Screen'));
      case 3:
        return const CalendarScreen();
      case 4:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }
}

