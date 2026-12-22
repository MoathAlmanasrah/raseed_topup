import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [Color(0xFF0B100E), Color(0xFF101814), Color(0xFF0C1210)]
              : const [Color(0xFFF6F1E8), Color(0xFFF3EEE6), Color(0xFFEFE8DC)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            right: -40,
            child: _Glow(
              color: (isDark ? AppColors.mint : AppColors.emerald).withValues(
                alpha: isDark ? 0.16 : 0.12,
              ),
              size: 240,
            ),
          ),
          Positioned(
            bottom: 80,
            left: -70,
            child: _Glow(
              color: AppColors.gold.withValues(alpha: isDark ? 0.10 : 0.16),
              size: 220,
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}
