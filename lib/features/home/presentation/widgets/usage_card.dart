import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../../../core/widgets/cards/info_card.dart';
import '../../../../core/widgets/progress/progress_ring.dart';

class UsageCard extends StatelessWidget {
  const UsageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          const ProgressRing(
            progress: 0.45,
            value: '2h 15m',
            label: 'Today\'s Usage',
          ),

          const SizedBox(height: AppSpacing.xl),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: 0.45,
              minHeight: 8,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          Row(
            children: const [
              Expanded(
                child: InfoCard(
                  title: 'Daily Limit',
                  value: '5 Hours',
                  icon: Icons.timer_outlined,
                  useGlass: false,
                ),
              ),

              SizedBox(width: AppSpacing.lg),

              Expanded(
                child: InfoCard(
                  title: 'Remaining',
                  value: '2h 45m',
                  icon: Icons.hourglass_bottom_rounded,
                  useGlass: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
