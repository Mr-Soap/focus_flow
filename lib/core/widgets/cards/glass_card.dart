import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../app/theme/app_radius.dart';
import '../../effects/glass_effect.dart';
import '../../effects/gloss_overlay.dart';


class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Stack(
          children: [
            Container(
              padding: padding,
              width: double.infinity,
              decoration: GlassEffect.decoration(),
              child: child,
            ),

            const Positioned.fill(
              child: GlossOverlay(),
            ),
          ],
        ),
      ),
    );
  }
}
