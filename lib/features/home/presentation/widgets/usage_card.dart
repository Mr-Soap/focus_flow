import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../../../core/widgets/progress/progress_ring.dart';

class UsageCard extends StatelessWidget {
  const UsageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          ProgressRing(
            progress: .45,
            value: "2h 15m",
            label: "Today's Usage",
          ),

          const SizedBox(height: AppSpacing.lg),

          Text(
            "Daily Limit",
            style: AppTypography.caption,
          ),

          const SizedBox(height: AppSpacing.xs),

          Text(
            "5 Hours",
            style: AppTypography.body,
          ),
        ],
      ),
    );
  }
}