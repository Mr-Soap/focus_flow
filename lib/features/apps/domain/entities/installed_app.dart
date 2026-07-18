import 'package:flutter/material.dart';

class InstalledApp {
  final String name;
  final IconData icon;
  final int? limitMinutes;

  const InstalledApp({
    required this.name,
    required this.icon,
    this.limitMinutes,
  });

  bool get hasLimit => limitMinutes != null;
}