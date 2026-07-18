import 'package:flutter/material.dart';
import 'package:focus_flow/features/apps/presentation/widgets/apps_summary_card.dart';

import '../../../../core/widgets/layout/app_scaffold.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/input/app_search_bar.dart';
import '../../../../core/widgets/text/section_title.dart';
import '../../data/apps_dummy.dart';
import '../widgets/app_limit_tile.dart';

class AppsPage extends StatelessWidget {
  const AppsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: ListView(
        children: [
          // title
          const SectionTitle(
            title: "My Apps",
            subtitle: "Manage your app limits",
          ),

          const SizedBox(height: AppSpacing.lg),

          // summarycard
          const AppsSummaryCard(),

          const SizedBox(height: AppSpacing.xl),

          // search bar
          const AppSearchBar(
            hintText: "Search apps...",
          ),

          const SizedBox(height: AppSpacing.xl),

          ...AppsDummy.apps.map(
            (app) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppLimitTile(app: app),
            ),
          ),
        ],
      )
    );
  }
}