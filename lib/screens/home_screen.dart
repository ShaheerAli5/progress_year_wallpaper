import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'wallpaper_with_time_ui.dart';
import '../services/wallpaper_service.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onThemeToggle;
  const HomeScreen({required this.onThemeToggle, super.key});

  @override
  Widget build(BuildContext context) {
    final screenshotController = ScreenshotController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Year Progress Wallpaper"),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: onThemeToggle,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Screenshot(
              controller: screenshotController,
              child: const WallpaperWithTimeUI(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => WallpaperService.saveScreenshot(screenshotController),
            child: const Text("Save Wallpaper"),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => WallpaperService.setWallpaper(screenshotController),
            child: const Text("Set as Wallpaper"),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
