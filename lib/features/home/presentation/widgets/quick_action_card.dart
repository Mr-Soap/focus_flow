import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/cards/glass_card.dart';

class QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 1.1,
        child: GestureDetector(
          onTap: onTap,
          child: GlassCard(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: .55)
                  ),
                  child: Icon(
                    icon,
                    size: 30,
                  ),
                ),
        
                const SizedBox(height: AppSpacing.md),
        
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppTypography.body,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}