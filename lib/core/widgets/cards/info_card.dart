import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import 'glass_card.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData? icon;
  final bool useGlass;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.useGlass = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 26),
          const SizedBox(height: AppSpacing.sm),
        ],

        Text(title, style: AppTypography.caption),

        const SizedBox(height: AppSpacing.sm),

        Text(value, style: AppTypography.headline),

        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(subtitle!, style: AppTypography.caption),
        ],
      ],
    );

    if (!useGlass) {
      return content;
    }

    return GlassCard(child: content);
  }
}
