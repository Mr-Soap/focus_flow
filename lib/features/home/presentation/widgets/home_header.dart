import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/buttons/app_icon_button.dart';
import '../../../../core/widgets/cards/glass_card.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());

    return GlassCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good Morning",
                  style: AppTypography.caption,
                ),

                const SizedBox(height: AppSpacing.xs),

                Text(
                  "Mister Sopian",
                  style: AppTypography.headline,
                ),
                
                const SizedBox(height: 4),

                Text(
                  today,
                  style: AppTypography.caption,
                ),
              ],
            ),
          ),
          AppIconButton(
            icon: Icons.settings_rounded,
            onPressed: () {},
          )
        ],
      ),
    );
  }
}