import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/layout/app_scaffold.dart';
import '../widgets/app_usage_tile.dart';
import '../widgets/home_header.dart';
import '../widgets/quick_actions.dart';
import '../widgets/usage_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: ListView(
        children: const [
          HomeHeader(),

          SizedBox(height: AppSpacing.lg),

          UsageCard(),

          SizedBox(height: AppSpacing.lg),

          QuickActions(),

          SizedBox(height: AppSpacing.xl),

          AppUsageTile(
            icon: Icon(Icons.camera_alt_rounded),
            name: "Instagram",
            time: "25 min",
          ),

          SizedBox(height: AppSpacing.md),

          AppUsageTile(
            icon: Icon(Icons.ondemand_video_rounded),
            name: "YouTube",
            time: "1h 10m",
          ),
        ],
      ),
    );
  }
}