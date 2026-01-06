import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/managers/shared_preferences_manager.dart';
import '../../../../core/shared_widgets/base/base_widget.dart';
import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../home/presentation/widgets/app_bar_custom.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _handleLogout(BuildContext context) {
    context.read<AuthCubit>().logout();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthInitial) {
          context.go(AppConstants.routeLogin);
        }
      },
      child: BaseWidget(
        appBar: const AppBarCustom(title: 'Profile'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: ColorsManager.black,
                  child: Icon(
                    Icons.person,
                    size: 50,
                    color: ColorsManager.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  SharedPreferencesManager.getEmail() ?? 'User Profile',
                  style: TextManager.bodyMedium,
                ),
              ),
              const SizedBox(height: 48),
              CustomButton(
                text: 'Logout',
                onPressed: () => _handleLogout(context),
                backgroundColor: ColorsManager.red,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

