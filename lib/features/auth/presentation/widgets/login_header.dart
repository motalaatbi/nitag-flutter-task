import 'package:flutter/material.dart';
import '../../../../core/theme/colors_manager.dart';
import '../../../../core/theme/text_manager.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Login', style: TextManager.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Sign in to your account',
          style: TextManager.withColor(TextManager.bodyLarge, ColorsManager.grey),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

