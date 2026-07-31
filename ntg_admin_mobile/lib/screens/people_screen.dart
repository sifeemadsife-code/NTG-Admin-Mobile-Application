import 'package:flutter/material.dart';

import '../theme/app_layout.dart';
import 'engineers_screen.dart';
import 'students_screen.dart';

class PeopleScreen extends StatelessWidget {
  const PeopleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF620000),
      appBar: AppBar(
        title: const Text('People'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: Icon(Icons.groups_rounded, color: Colors.white, size: 35),
        ),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: 28,
        ),
        backgroundColor: const Color(0xFF620000),
        foregroundColor: Colors.white,
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      ),
      body: AppListSurface(
        child: ListView(
          children: [
            AppListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF620000),
                child: Icon(Icons.engineering_rounded, color: Colors.white),
              ),
              title: const Text('Engineers'),
              subtitle: const Text('View engineers and their profiles'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EngineersScreen()),
              ),
            ),
            const Divider(height: 1),
            AppListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF620000),
                child: Icon(Icons.school_rounded, color: Colors.white),
              ),
              title: const Text('Students'),
              subtitle: const Text('View students and their details'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const StudentsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
