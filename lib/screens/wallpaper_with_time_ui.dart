import 'package:flutter/material.dart';
import '../widgets/final_wallpaper_ui.dart';
import '../services/settings_service.dart';

class WallpaperWithTimeUI extends StatefulWidget {
  const WallpaperWithTimeUI({super.key});
  @override
  State<WallpaperWithTimeUI> createState() => _WallpaperWithTimeUIState();
}

class _WallpaperWithTimeUIState extends State<WallpaperWithTimeUI> {
  String dotShape = 'circle';
  String theme = 'dark';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() async {
    dotShape = await SettingsService.getDotShape();
    theme = await SettingsService.getTheme();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final currentDay = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
    final timeString = '${now.hour.toString().padLeft(2,'0')}:${now.minute.toString().padLeft(2,'0')}';
    final dateString = '${_weekdayName(now.weekday)}, ${now.day}-${now.month}-${now.year}';

    bool isDark = theme == 'dark' || theme == 'neon';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: BoxDecoration(
        gradient: theme == 'neon'
            ? const LinearGradient(
          colors: [Colors.purple, Colors.blueAccent, Colors.cyan],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : isDark
            ? const LinearGradient(
          colors: [Color(0xFF0D0D0D), Color(0xFF1A1F2B), Color(0xFF101010)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        )
            : LinearGradient(
          colors: [Colors.white, Colors.grey.shade200],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            timeString,
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.w200,
              letterSpacing: 2,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 2
                ..color = isDark ? Colors.blueAccent : Colors.deepPurpleAccent,
              shadows: [
                Shadow(
                  blurRadius: 20,
                  color: isDark ? Colors.blueAccent : Colors.deepPurpleAccent,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            dateString,
            style: TextStyle(
              fontSize: 18,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 40),
          Expanded(
            child: FinalWallpaperUI(
              currentDay: currentDay,
              dotShape: dotShape,
            ),
          ),
        ],
      ),
    );
  }

  String _weekdayName(int weekday) {
    const names = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    return names[weekday-1];
  }
}
