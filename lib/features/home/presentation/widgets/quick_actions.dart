import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/buttons/primary_button.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: PrimaryButton(
            text: "Add Limit",
            icon: Icons.add_rounded,
            onPressed: () {},
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: PrimaryButton(
            text: "Statistics",
            icon: Icons.bar_chart_rounded,
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}