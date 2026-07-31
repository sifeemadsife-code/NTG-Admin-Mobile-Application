import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:ntg_flutter_viewer/screens/courses_screen.dart';
import 'package:ntg_flutter_viewer/screens/reports_screen.dart';
import 'package:ntg_flutter_viewer/screens/training_programs_screen.dart';
import 'dashboard_screen.dart';
import 'people_screen.dart';
import '../services/notification_monitor.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    NotificationMonitor.instance.start();
  }

  final _pages = const [
    DashboardScreen(),
    PeopleScreen(),
    ReportsScreen(),
    TrainingProgramsScreen(),
    CoursesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final inactiveColor =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: .75);
    final navBackground = Theme.of(context).cardColor;

    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Container(
            decoration: BoxDecoration(
              color: navBackground,
              borderRadius: BorderRadius.circular(30),
            ),
            child: GNav(
              // Recreate the navigation state when its tab structure changes.
              key: const ValueKey('main-navigation-v2'),
              rippleColor: const Color.fromARGB(255, 145, 18, 18),
              hoverColor: const Color.fromARGB(255, 66, 24, 24),
              gap: 4,
              activeColor: Colors.white,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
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
                  icon: Icons.groups_rounded,
                  text: "People",
                ),
                GButton(
                  icon: Icons.description_rounded,
                  text: "Reports",
                ),
                GButton(
                  icon: Icons.computer_rounded,
                  text: "Programs",
                ),
                GButton(
                  icon: Icons.subject_rounded,
                  text: "Subjects",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
