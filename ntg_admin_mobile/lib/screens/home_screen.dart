import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:ntg_flutter_viewer/screens/reports_screen.dart';
import 'package:ntg_flutter_viewer/screens/training_programs_screen.dart';
import 'dashboard_screen.dart';
import 'engineers_screen.dart';
import 'students_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final _pages = const [
    DashboardScreen(),
    EngineersScreen(),
    StudentsScreen(),
    ReportsScreen(),
    TrainingProgramsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inactiveColor =
        Theme.of(context).colorScheme.onSurface.withOpacity(.75);
    final navBackground = Theme.of(context).cardColor;

    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
              color: navBackground,
              borderRadius: BorderRadius.circular(30),
            ),
            child: GNav(
              rippleColor: const Color.fromARGB(255, 145, 18, 18),
              hoverColor: const Color.fromARGB(255, 66, 24, 24),
              gap: 8,
              activeColor: Colors.white,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: const Color(0xFF620000),
              color: inactiveColor,
              selectedIndex: _index,
              onTabChange: (value) {
                setState(() {
                  _index = value;
                });
              },
              tabs: const [
                GButton(
                  icon: Icons.dashboard_rounded,
                  text: "Dashboard",
                ),
                GButton(
                  icon: Icons.engineering_rounded,
                  text: "Engineers",
                ),
                GButton(
                  icon: Icons.school_rounded,
                  text: "Students",
                ),
                GButton(
                  icon: Icons.description_rounded,
                  text: "Reports",
                ),
                GButton(
                  icon: Icons.computer_rounded,
                  text: "Programs",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
