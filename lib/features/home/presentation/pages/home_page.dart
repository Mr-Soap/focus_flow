import 'package:flutter/material.dart';

import 'package:focus_flow/core/widgets/navigation/floating_navbar.dart';
import 'package:focus_flow/core/widgets/text/section_title.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/layout/app_scaffold.dart';
import '../../data/dummy/home_dummy.dart';
import '../widgets/app_usage_tile.dart';
import '../widgets/home_header.dart';
import '../widgets/quick_actions.dart';
import '../widgets/usage_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      bottomNavigationBar: FloatingNavbar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
      child: ListView(
        children: [
          HomeHeader(),

          const SizedBox(height: AppSpacing.lg),

          UsageCard(),

          const SizedBox(height: AppSpacing.lg),

          SectionTitle(title: "Quick Actions"),

          const SizedBox(height: AppSpacing.md),

          QuickActions(),

          const SizedBox(height: AppSpacing.xl),

          SectionTitle(title: "Most Used Apps"),

          const SizedBox(height: AppSpacing.md),

          ...HomeDummy.apps.map(
            (app) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: AppUsageTile(
                app: app,
              ),
            ),
          ),

        ],
      ),
    );
  }
}