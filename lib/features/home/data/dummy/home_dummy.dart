import 'package:flutter/material.dart';
import '../../domain/entities/app_usage.dart';

class HomeDummy {
  HomeDummy._();

  static const List<AppUsage> apps = [
    AppUsage(
      name: "Instagram",
      minutes: 25,
      icon: Icons.camera_alt_rounded,
    ),
    
    AppUsage(
      name: "YouTube",
      minutes: 83,
      icon: Icons.play_circle_fill_rounded,
    ),

    AppUsage(
      name: "Whatsapp",
      minutes: 40,
      icon: Icons.chat,
    ),

    AppUsage(
      name: "TikTok",
      minutes: 19,
      icon: Icons.music_note_rounded
    ),
  ];
}