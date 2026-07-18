import 'package:flutter/material.dart';
import '../../domain/entities/app_usage.dart';

class HomeDummy {
  HomeDummy._();

  static const List<AppUsage> apps = [
    AppUsage(
      name: "Instagram",
      minutes: 25,
      icon: Icons.camera_alt_rounded,
      progress: 0.12,
    ),
    
    AppUsage(
      name: "YouTube",
      minutes: 83,
      icon: Icons.play_circle_fill_rounded,
      progress: 1.42,
    ),

    AppUsage(
      name: "Whatsapp",
      minutes: 40,
      icon: Icons.chat,
      progress: 0.22,
    ),

    AppUsage(
      name: "TikTok",
      minutes: 19,
      icon: Icons.music_note_rounded,
      progress: 0.50,
    ),
  ];
}