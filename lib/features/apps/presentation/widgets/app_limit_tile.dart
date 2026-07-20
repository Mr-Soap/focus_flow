import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../domain/entities/installed_app.dart';

class AppLimitTile extends StatelessWidget {
  final InstalledApp app;
  final VoidCallback? onTap;

  const AppLimitTile({super.key, required this.app, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        child: Row(
          children: [

            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: .15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(app.icon, color: AppColors.primary),
            ),

            const SizedBox(width: AppSpacing.md),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(app.name, style: AppTypography.body),

                  const SizedBox(height: AppSpacing.xs),

                  Text(
                    app.hasLimit ? "${app.limitMinutes} Minutes" : "No Limit",
                    style: AppTypography.caption,
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
