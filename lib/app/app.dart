import 'package:flutter/material.dart';

import '../features/home/presentation/pages/home_page.dart';
import 'theme/app_theme.dart';

class FocusFlowApp extends StatelessWidget {
  const FocusFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FocusFlow',
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}