import 'package:flutter/material.dart';
import 'package:focus_flow/features/home/domain/entities/app_usage.dart';

import '../../../../core/widgets/cards/glass_card.dart';

class AppUsageTile extends StatelessWidget {
  final AppUsage app;

  const AppUsageTile({
    super.key,
    required this.app,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(app.icon),

          const SizedBox(width: 16),

          Expanded(
            child: Text(app.name),
          ),

          Text(app.formattedTime),
        ],
      ),
    );
  }
}