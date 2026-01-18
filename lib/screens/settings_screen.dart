import 'package:flutter/material.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _selectedDotShape = 'circle';
  String _selectedTheme = 'dark';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() async {
    _selectedDotShape = await SettingsService.getDotShape();
    _selectedTheme = await SettingsService.getTheme();
    setState(() {});
  }

  void _saveDotShape(String shape) async {
    await SettingsService.saveDotShape(shape);
    setState(() {
      _selectedDotShape = shape;
    });
  }

  void _saveTheme(String theme) async {
    await SettingsService.saveTheme(theme);
    setState(() {
      _selectedTheme = theme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Dot Shape', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: _selectedDotShape,
              items: const [
                DropdownMenuItem(value: 'circle', child: Text('Circle')),
                DropdownMenuItem(value: 'square', child: Text('Square')),
                DropdownMenuItem(value: 'star', child: Text('Star')),
              ],
              onChanged: (value) {
                if (value != null) _saveDotShape(value);
              },
            ),
            const SizedBox(height: 30),
            const Text('Theme', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: _selectedTheme,
              items: const [
                DropdownMenuItem(value: 'dark', child: Text('Dark')),
                DropdownMenuItem(value: 'light', child: Text('Light')),
                DropdownMenuItem(value: 'neon', child: Text('Neon')),
              ],
              onChanged: (value) {
                if (value != null) _saveTheme(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}
