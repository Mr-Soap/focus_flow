import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/cards/glass_card.dart';

class AppsSummaryCard extends StatelessWidget {
  const AppsSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primary,
            child: Icon(
              Icons.shield_outlined,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // protected apps
                Text(
                  'Protected Apps',
                  style: AppTypography.caption,
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  '3 of 12 Apps',
                  style: AppTypography.headline,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}