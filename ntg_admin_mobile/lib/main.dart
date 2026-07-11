import 'package:flutter/material.dart';
import 'package:ntg_flutter_viewer/screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeController.instance.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const _brandColor = Color(0xFF620000);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance.themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: _brandColor,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF7F7F9),
            cardTheme: const CardThemeData(elevation: 1),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: _brandColor,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            cardTheme: const CardThemeData(elevation: 1),
          ),
          home: const LoginScreen(),
        );
      },
    );
  }
}
