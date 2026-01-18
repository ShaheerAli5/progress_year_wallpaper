import 'package:flutter/material.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'screens/home_screen.dart';
import 'theme/app_themes.dart';
import 'services/wallpaper_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AndroidAlarmManager.initialize();

  // Schedule daily wallpaper update at 00:01
  await AndroidAlarmManager.periodic(
    const Duration(days: 1),
    0,
    WallpaperService.updateDailyWallpaper,
    startAt: DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 0, 1),
    exact: true,
    wakeup: true,
  );

  runApp(const YearProgressApp());
}

class YearProgressApp extends StatefulWidget {
  const YearProgressApp({super.key});
  @override
  State<YearProgressApp> createState() => _YearProgressAppState();
}

class _YearProgressAppState extends State<YearProgressApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Year Progress Wallpaper',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: _themeMode,
      home: HomeScreen(onThemeToggle: toggleTheme),
    );
  }
}
