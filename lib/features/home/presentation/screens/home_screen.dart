import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/navigation/presentation/cubit/navigation_cubit.dart';
import '../../../../core/shared_widgets/base/base_widget.dart';
import '../../../../core/theme/assets.gen.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../cubit/home_cubit.dart';
import '../widgets/app_bar_custom.dart';
import '../widgets/productivity_chart.dart';
import '../widgets/project_status_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      initFunction: () {
        context.read<HomeCubit>().loadProjects();
      },
      appBar: const AppBarCustom(title: 'Project Summary'),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is HomeError) {
            return Center(child: Text('Error: ${state.message}'));
          }

          if (state is HomeLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ProjectStatusCard(
                        title: 'Project In Progress',
                        count: state.projectCounts[ProjectStatus.inProgress] ?? 0,
                        color: ColorsManager.blue,
                        icon: Assets.icons.clock,
                      ),
                      const SizedBox(width: 12),
                      ProjectStatusCard(
                        title: 'Project Completed',
                        count: state.projectCounts[ProjectStatus.completed] ?? 0,
                        color: ColorsManager.green,
                        icon: Assets.icons.verify,
                      ),
                      const SizedBox(width: 12),
                      ProjectStatusCard(
                        title: 'Project Cancelled',
                        count: state.projectCounts[ProjectStatus.cancelled] ?? 0,
                        color: ColorsManager.red,
                        icon: Assets.icons.close,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        context.read<NavigationCubit>().changeIndex(1);
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'View All Project',
                        style: TextManager.bodyLarge.copyWith(
                          color: ColorsManager.black,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  ProductivityChart(monthlyStats: state.monthlyStats),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

