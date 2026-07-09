import 'package:flutter/material.dart';
import '../theme/theme_controller.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w900, fontSize: 28),
        backgroundColor: const Color(0xFF620000),
        foregroundColor: Colors.white,
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        )),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionTitle('Appearance'),
          Card(
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeController.instance.themeMode,
              builder: (context, mode, _) {
                return Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      title: const Text('System default'),
                      subtitle: const Text('Follows your device setting'),
                      secondary: const Icon(Icons.brightness_auto),
                      value: ThemeMode.system,
                      groupValue: mode,
                      activeColor: const Color(0xFF620000),
                      onChanged: (v) =>
                          ThemeController.instance.setThemeMode(v!),
                    ),
                    const Divider(height: 1),
                    RadioListTile<ThemeMode>(
                      title: const Text('Light'),
                      secondary: const Icon(Icons.light_mode),
                      value: ThemeMode.light,
                      groupValue: mode,
                      activeColor: const Color(0xFF620000),
                      onChanged: (v) =>
                          ThemeController.instance.setThemeMode(v!),
                    ),
                    const Divider(height: 1),
                    RadioListTile<ThemeMode>(
                      title: const Text('Dark'),
                      secondary: const Icon(Icons.dark_mode),
                      value: ThemeMode.dark,
                      groupValue: mode,
                      activeColor: const Color(0xFF620000),
                      onChanged: (v) =>
                          ThemeController.instance.setThemeMode(v!),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          _SectionTitle('About'),
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('NTG Admin Mobile'),
              subtitle: Text(
                  'NTG Admin is a companion app for managing IT engineering staff, students, and training programs at NTG. Built for administrators , it provides quick access to profiles, performance feedback, and dashboard\nAll in one place'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}
