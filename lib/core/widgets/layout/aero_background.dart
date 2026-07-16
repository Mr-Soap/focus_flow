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
    return Container(
      decoration: const BoxDecoration(
        gradient: AppGradients.background
      ),
      child: child,
    );
  }
}