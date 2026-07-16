import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/cards/glass_card.dart';

class AppUsageTile extends StatelessWidget {
  final Widget icon;
  final String name;
  final String time;

  const AppUsageTile({
    super.key,
    required this.icon,
    required this.name,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: icon,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              name,
              style: AppTypography.body,
            ),
          ),
          Text(
            time,
            style: AppTypography.caption,
          )
        ],
      ),
    );
  }
}