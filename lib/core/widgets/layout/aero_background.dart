import 'package:flutter/material.dart';

import '../../../app/theme/app_gradients.dart';

class AeroBackground extends StatelessWidget {
  final Widget child;

  const AeroBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: AppGradients.background,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: _buildCircle(
              220,
              Colors.white.withValues(alpha: .20),
            ),
          ),

          Positioned(
            bottom: -80,
            left: -60,
            child: _buildCircle(
              180,
              Colors.cyan.withValues(alpha: .10),
            ),
          ),

          Positioned.fill(child: child),
        ],
      ),
    );
  }

  Widget _buildCircle(
    double size,
    Color color,
  ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}