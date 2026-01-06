import 'package:flutter/material.dart';
import '../../../theme/colors_manager.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: ColorsManager.white,
        boxShadow: [
          BoxShadow(
            color: ColorsManager.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.grid_view, 0, context),
          _buildNavItem(Icons.folder, 1, context),
           const SizedBox(),
          _buildNavItem(Icons.calendar_today, 3, context),
          _buildNavItem(Icons.person, 4, context),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    int index,
    BuildContext context, {
    bool isCenter = false,
  }) {
    final isSelected = currentIndex == index;
    final size = isCenter ? 50.0 : 24.0;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        width: isCenter ? 50 : 40,
        height: isCenter ? 50 : 40,
        decoration: isCenter
            ? const BoxDecoration(
                shape: BoxShape.circle,
                color: ColorsManager.black,
              )
            : null,
        child: Icon(
          icon,
          size: size,
          color: isCenter
              ? ColorsManager.white
              : isSelected
                  ? ColorsManager.black
                  : ColorsManager.grey,
        ),
      ),
    );
  }
}

