import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:wallpaper_manager_flutter/wallpaper_manager_flutter.dart';
import '../screens/wallpaper_with_time_ui.dart';

class WallpaperService {
  static final ScreenshotController _controller = ScreenshotController();

  /// Save screenshot to temp file
  static Future<File?> _saveTempImage(Uint8List imageBytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/year_progress_wallpaper.png');
    await file.writeAsBytes(imageBytes);
    return file;
  }

  /// Save wallpaper preview image
  static Future<void> saveScreenshot(ScreenshotController controller) async {
    Uint8List? image = await controller.capture(pixelRatio: 3.0);
    if (image == null) return;

    await _saveTempImage(image);
  }

  /// Set lock screen wallpaper
  static Future<void> setWallpaper(ScreenshotController controller) async {
    Uint8List? image = await controller.capture(pixelRatio: 3.0);
    if (image == null) return;

    File? file = await _saveTempImage(image);
    if (file == null) return;

    final manager = WallpaperManagerFlutter();
    await manager.setWallpaper(
      file,
      WallpaperManagerFlutter.lockScreen,
    );
  }

  /// Daily auto-update wallpaper
  static Future<void> updateDailyWallpaper() async {
    Uint8List? image = await _controller.captureFromWidget(
      const WallpaperWithTimeUI(),
      pixelRatio: 3.0,
    );

    if (image == null) return;

    File? file = await _saveTempImage(image);
    if (file == null) return;

    final manager = WallpaperManagerFlutter();
    await manager.setWallpaper(
      file,
      WallpaperManagerFlutter.lockScreen,
    );
  }
}
