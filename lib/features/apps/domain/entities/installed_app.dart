import 'package:flutter/material.dart';

class InstalledApp {
  final String packageName;
  final String name;
  final IconData icon;
  final int? limitMinutes;
  final bool enableLimit;
  final bool blockAfterLimit;

  const InstalledApp({
    required this.packageName,
    required this.name,
    required this.icon,
    this.limitMinutes,
    this.enableLimit = true,
    this.blockAfterLimit = true,
  });

  bool get hasLimit => limitMinutes != null;
}
