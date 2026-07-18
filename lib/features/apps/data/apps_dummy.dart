import 'package:flutter/material.dart';

import '../domain/entities/installed_app.dart';

class AppsDummy {
  static const apps = [
    InstalledApp(
      name: "Instagram",
      icon: Icons.camera_alt_rounded,
      limitMinutes: 30,
    ),

    InstalledApp(
      name: "YouTube",
      icon: Icons.play_circle_fill_rounded,
      limitMinutes: 60,
    ),

    InstalledApp(
      name: "TikTok",
      icon: Icons.music_note_rounded,
    ),

    InstalledApp(
      name: "Facebook",
      icon: Icons.facebook_rounded,
    ),

    InstalledApp(
      name: "WhatsApp",
      icon: Icons.chat_rounded,
      limitMinutes: 45,
    ),
  ];
}