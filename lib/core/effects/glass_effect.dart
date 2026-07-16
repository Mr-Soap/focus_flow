import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_radius.dart';

class GlassEffect {
  GlassEffect._();

  static BoxDecoration decoration({
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      color: AppColors.glass,
      borderRadius:
          borderRadius ??
          BorderRadius.circular(AppRadius.lg),

      border: Border.all(
        color: Colors.white.withValues(alpha: .45),
        width: 1.2,
      ),
    );
  }
}