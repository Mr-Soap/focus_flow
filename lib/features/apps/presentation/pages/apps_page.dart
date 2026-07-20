import 'package:flutter/material.dart';
import 'package:focus_flow/features/apps/presentation/pages/app_detail_page.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/input/app_search_bar.dart';
import '../../../../core/widgets/layout/app_scaffold.dart';
import '../../../../core/widgets/text/section_title.dart';
import '../../data/apps_dummy.dart';
import '../widgets/app_limit_tile.dart';
import '../widgets/apps_summary_card.dart';

class AppsPage extends StatelessWidget {
  const AppsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: ListView(
        children: [
          const SectionTitle(
            title: "My Apps",
            subtitle: "Manage app usage limits",
          ),

          const SizedBox(height: AppSpacing.lg),

          const AppsSummaryCard(),

          const SizedBox(height: AppSpacing.xl),

          const AppSearchBar(hintText: "Search apps..."),

          const SizedBox(height: AppSpacing.xl),

          ...AppsDummy.apps.map(
            (app) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: AppLimitTile(
                app: app,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AppDetailPage(appName: app.name),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
