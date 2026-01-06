import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nitag_flutter_task/core/shared_widgets/base/base_widget.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/auth_service.dart';
import '../../../../core/theme/text_manager.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      initFunction: () async {
        await Future.delayed(const Duration(seconds: 2));

        final authService = AuthService();
        final isLoggedIn = await authService.isLoggedIn();

        if (isLoggedIn) {
          context.go(AppConstants.routeHome);
        } else {
          context.go(AppConstants.routeLogin);
        }
      },
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 24),
            Text('Loading...', style: TextManager.bodyLarge),
          ],
        ),
      ),
    );
  }
}
