import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import 'quick_action_card.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Upper Row
        Row(
          children: [
            QuickActionCard(
              icon: Icons.add_circle_outline_rounded,
              title: "Add Limit",
              onTap: () {},
            ),

            const SizedBox(width: AppSpacing.md),

            QuickActionCard(
              icon: Icons.bar_chart_rounded,
              title: "Statistics",
              onTap: () {},
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        //Bottom Row
        Row(
          children: [
            QuickActionCard(
              icon: Icons.apps_rounded,
              title: "My Apps",
              onTap: () {},
            ),

            const SizedBox(width: AppSpacing.md),

            QuickActionCard(
              icon: Icons.settings_rounded,
              title: "Settings",
              onTap: () {},
            )
          ],
        )
      ],
    );
  }
}