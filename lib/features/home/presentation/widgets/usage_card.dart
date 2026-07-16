import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/cards/glass_card.dart';
import '../../../../core/widgets/progress/progress_ring.dart';

class UsageCard extends StatelessWidget {
  const UsageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const GlassCard(
      child: Column(
        children: [
          ProgressRing(
            progress: .45,
            value: "2h 15m",
            label: "Today's Usage",
          ),
          SizedBox(height: AppSpacing.lg),
          Text("Keep your focus today")
        ],
      ),
    );
  }
}