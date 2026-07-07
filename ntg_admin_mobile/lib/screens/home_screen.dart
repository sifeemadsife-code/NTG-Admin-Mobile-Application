import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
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
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(30),
        child: GNav(
            rippleColor: Color.fromARGB(255, 145, 18, 18),
            hoverColor: Color.fromARGB(255, 66, 24, 24),
            gap: 8,
            activeColor: Colors.white,
            iconSize: 24,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            duration: Duration(milliseconds: 400),
            tabBackgroundColor: Color(0xFF620000),
            color: Colors.black,
            selectedIndex: _index,
            onTabChange: (value) {
              setState(() {
                _index = value;
              });
            },
            tabs: const [
              GButton(icon: Icons.dashboard_rounded, text: "Dashboard"),
              GButton(icon: Icons.engineering_rounded, text: "Engineers"),
              GButton(icon: Icons.school_rounded, text: "Students"),
            ]),
      ),
    );
  }
}
