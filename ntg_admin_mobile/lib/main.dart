import 'package:flutter/material.dart';
import 'package:ntg_flutter_viewer/screens/courses_screen.dart';
import 'package:ntg_flutter_viewer/screens/login_screen.dart';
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
            appBarTheme: const AppBarTheme(
              backgroundColor: _brandColor,
              foregroundColor: Colors.white,
            ),
            cardTheme: const CardThemeData(
              elevation: 0,
              color: Colors.white,
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
              ),
            ),
            inputDecorationTheme: const InputDecorationTheme(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14))),
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: _brandColor,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF121212),
            appBarTheme: const AppBarTheme(
              backgroundColor: _brandColor,
              foregroundColor: Colors.white,
            ),
            cardTheme: const CardThemeData(
              elevation: 0,
              color: Color(0xFF1E1E1E),
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: Colors.white.withOpacity(0.06),
              border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14))),
            ),
          ),
          home: const LoginScreen(),
        );
      },
    );
  }
}
