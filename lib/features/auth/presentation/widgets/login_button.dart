import 'package:flutter/material.dart';

import '../../../../core/shared_widgets/custom_button.dart';
import '../../../../core/theme/colors_manager.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const LoginButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: 'Login',
      onPressed: onPressed,
      backgroundColor: isLoading ? ColorsManager.grey : ColorsManager.blue900,
      isLoading: isLoading,
    );
  }
}

