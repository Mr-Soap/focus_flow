import 'package:flutter/material.dart';

class AppShadow {
  AppShadow._();

  static List<BoxShadow> get soft => [
    BoxShadow(
      color: Colors.blue.withValues(alpha: 0.08),
      blurRadius: 25,
      spreadRadius: 2,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> get glass => [
    BoxShadow(
      color: Colors.white.withValues(alpha: 0.35),
      blurRadius: 30,
      spreadRadius: 3,
    ),
  ];
}
