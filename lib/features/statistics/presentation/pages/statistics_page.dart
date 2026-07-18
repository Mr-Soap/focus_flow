import 'package:flutter/material.dart';

import '../../../../core/widgets/layout/app_scaffold.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      child: Center(
        child: Text('Statistics Page'),
      ),
    );
  }
}