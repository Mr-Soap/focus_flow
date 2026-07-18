import 'package:flutter/material.dart';

class AppUsage {
  final String name;
  final int minutes;
  final IconData icon;
  final double progress;

  const AppUsage({
    required this.name,
    required this.minutes,
    required this.icon,
    required this.progress,
  });

  String get formattedTime {
    if (minutes >= 60) {
      final hours = minutes ~/ 60;
      final remainingMinutes = minutes % 60;

      if (remainingMinutes == 0) {
        return '${hours}h';
      }

      return'${hours}h ${remainingMinutes}m';
    }
    return '${minutes}m';
  }
}