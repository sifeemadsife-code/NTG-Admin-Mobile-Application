import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const NtgViewerApp());
}

class NtgViewerApp extends StatelessWidget {
  const NtgViewerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NTG Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF620000),
      ),
      home: const HomeScreen(),
    );
  }
}
