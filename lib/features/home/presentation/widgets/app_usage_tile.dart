import 'package:flutter/material.dart';

import 'package:focus_flow/app/theme/app_colors.dart';
import 'package:focus_flow/app/theme/app_typography.dart';
import 'package:focus_flow/features/home/domain/entities/app_usage.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../../../app/theme/app_spacing.dart';

class AppUsageTile extends StatelessWidget {
  final AppUsage app;

  const AppUsageTile({
    super.key,
    required this.app,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white.withValues(alpha: .55),
                child: Icon(
                  app.icon,
                  color: AppColors.primary,
                )
              ),
          
              const SizedBox(width: AppSpacing.md),
          
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      app.name,
                      style: AppTypography.body,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      app.formattedTime,
                      style: AppTypography.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: app.progress,
              borderRadius: BorderRadius.circular(20),
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}