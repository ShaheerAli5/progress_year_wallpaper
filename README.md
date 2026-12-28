# Year Progress Wallpaper

A Flutter utility that visualizes progress through the calendar year and provides an Android wallpaper workflow.

## Features

- Year-progress visualization and themed wallpaper preview
- Theme and dot-shape preferences
- Screenshot generation and Android wallpaper updates
- Daily wallpaper-update service

## Technology stack

Flutter · Dart · screenshot · wallpaper_manager_flutter · android_alarm_manager_plus · SharedPreferences

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `>=3.0.0 <4.0.0`).
- A supported device/emulator and the required platform development tools.
- Test wallpaper setting and background scheduling on an Android device that supports the required permissions. Other generated platform folders do not establish wallpaper support.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/progress_year_wallpaper.git
cd progress_year_wallpaper
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/screens/`](lib/screens/)
- [`lib/services/wallpaper_service.dart`](lib/services/wallpaper_service.dart)
- [`lib/services/settings_service.dart`](lib/services/settings_service.dart)
- [`lib/widgets/final_wallpaper_ui.dart`](lib/widgets/final_wallpaper_ui.dart)

## Project status

The repository contains the source code and application scaffold. Validate configuration, target-device behavior and any external services before deployment.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
